From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 06 Jun 2025 15:23:39 +0000
Message-ID: <391544.rc2132398896@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2132398896
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1387,17 +1418,48 @@ let
> [...]
> +                        inherit headError;
> +                      };
> +                      headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
> +                      value = null;
> +                    };
> +              in
> +              checkedAndMerged;
> +          };

So after a bit of tryage here are the numbers

`thunks: -0.06623 %`
`gc.totalBytes: -0.03893 %`
...

The other stats are similar in the sub `0.0x %` range.
I would conclude that at least the way i did wasn't sufficient.
I would also question, if we want to use the v2 interface for all types, this improvement would get only smaller over time, so it might not be worth having it at all. 

Here is what i did:
```
            v2 =
              { loc, defs }:
              # TODO: remove this once all types use the v2 interface
              if !(t1.merge ? v2) && !(t2.merge ? v2) then
                {
                  value =
                    let
                      defList = map (d: d.value) defs;
                    in
                    if lib.all (x: t1.check x) defList then
                      t1.merge loc defs
                    else if lib.all (x: t2.check x) defList then
                      t2.merge loc defs
                    else
                      mergeOneOption loc defs;
                  headError = checkDefsForError (x: t1.check x || t2.check x) loc defs;
                  valueMeta = { };
                }
              else
                let
                  t1CheckedAndMerged =
                    if t1.merge ? v2 then
                      t1.merge.v2 { inherit loc defs; }
                    else
                      {
                        value = t1.merge loc defs;
                        headError = checkDefsForError t1.check loc defs;
                        valueMeta = { };
                      };
                  t2CheckedAndMerged =
                    if t2.merge ? v2 then
                      t2.merge.v2 { inherit loc defs; }
                    else
                      {
                        value = t2.merge loc defs;
                        headError = checkDefsForError t2.check loc defs;
                        valueMeta = { };
                      };

                  checkedAndMerged =
                    if t1CheckedAndMerged.headError == null then
                      t1CheckedAndMerged
                    else if t2CheckedAndMerged.headError == null then
                      t2CheckedAndMerged
                    else
                      rec {
                        valueMeta = {
                          inherit headError;
                        };
                        headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
                        value = null;
                      };
                in
                checkedAndMerged;
```
