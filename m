From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 06 May 2025 11:43:48 +0000
Message-ID: <370444.rc2075288345@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2075288345
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,185 @@
> [...]
> +            name = lib.mkOption {
> +              type = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
> +              description = ''
> +                The name of the generator.
> +                This name will be used to refer to the generator in other generators.
> +              '';
> +              readOnly = true;
> +              default = generator.config._module.args.name;

```suggestion
              default = generator.name;
```
