From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-away: init module
Date: Fri, 01 Aug 2025 00:49:27 +0000
Message-ID: <414594.rc2246642661@nixpkgs.nixlore.dev>
In-Reply-To: <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev> <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594#discussion_r2246642661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-away.nix b/nixos/modules/services/networking/go-away.nix
> @@ -0,0 +1,257 @@
> [...]
> +                type = types.submodule {
> +                  freeformType = yamlFormat.type;
> +                  options = {
> +                    bind = lib.mkOption {
> +                      default = { };
> +                      type = types.submodule {
> +                        freeformType = yamlFormat.type;
> +                        options = {

```suggestion
                    bind = {
```

I think that is nesting it a bit too much. You can make bind an attribute set just like that and define options below it. The yaml format is valid for everything in the settings option.
