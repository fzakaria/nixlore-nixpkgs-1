From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 06 May 2025 11:24:38 +0000
Message-ID: <370444.rc2075259453@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2075259453
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,185 @@
> [...]
> +                  options = {
> +                    name = lib.mkOption {
> +                      type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
> +                      description = ''
> +                        name of the generated file
> +                      '';
> +                      readOnly = true;
> +                      default = file.config._module.args.name;

```suggestion
                lib.types.submodule ({ name, ... }: {
                  imports = [
                    config.vars.settings.fileModule
                  ];
                  options = {
                    name = lib.mkOption {
                      type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
                      description = ''
                        name of the generated file
                      '';
                      readOnly = true;
                      default = name;
```

This seems to be a much more idiomatic way of writing it. That piece of code had confused the hell out of me, but maybe I'm just used to different things.
