From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Tue, 29 Jul 2025 09:59:18 +0000
Message-ID: <363388.rc2239247567@nixpkgs.nixlore.dev>
In-Reply-To: <363388.patch.071a737afe8f@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.patch.071a737afe8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r2239247567
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +988,171 @@ optionalAttrs allowAliases aliases
> [...]
> +
> +                      keyValuePairs =
> +                        if (all (x: isAttrs x) v) then
> +                          specString
> +                        else if (all (x: isList x) v) then
> +                          spec
> +                        else if (all (x: !isAttrs x) v) then
> +                          standard

```suggestion
                      keyValuePairs =
                        if (all isAttrs v) then
                          specString
                        else if (all isList v) then
                          spec
                        else if (all (!isAttrs) v) then
                          standard
```
