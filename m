From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 05 Jul 2025 07:33:34 +0000
Message-ID: <412029.rc2186907231@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2186907231
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -988,4 +990,172 @@ optionalAttrs allowAliases aliases
> [...]
> +              bool
> +              number
> +              path
> +            ]))
> +            // {
> +              description = "KDL value";
> +            };
> +          kdlValue = either untypedKdlValue (

should this perhaps always be normalized to include a type? the *usage* of this doesn't have to change, but the *resulting value* could be more consistent, e.g.


```suggestion
          kdlValue = coercedTo untypedKdlValue (value: { inherit value; }) (
```
