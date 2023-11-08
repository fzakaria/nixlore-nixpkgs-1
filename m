From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/luks: Allow for many key files
Date: Wed, 08 Nov 2023 02:15:50 +0000
Message-ID: <266169.rc1385873706@nixpkgs.nixlore.dev>
In-Reply-To: <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
References: <266169@nixpkgs.nixlore.dev> <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266169#discussion_r1385873706
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -650,30 +639,25 @@ in
> [...]
> +            type = types.attrsOf (types.submodule (import ./luks/keys.nix {
> +              inherit config lib;
> +            }));
> +            default = { };
> +            example = literalExpression ''
> +              {
> +                default = {
> +                  file = "/dev/sdb1";

Could unify the attrName as the file name, however, feel like this is a bit harder to read. However, having arbitrary attrNames does add some noise.
```suggestion
                "/dev/sdb1" = {
```
