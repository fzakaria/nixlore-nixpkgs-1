From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Sat, 06 Jan 2024 21:59:25 +0000
Message-ID: <279235.rc1443864009@nixpkgs.nixlore.dev>
In-Reply-To: <279235.patch.5f4b6ea5dde8@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.patch.5f4b6ea5dde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1443864009
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -61,7 +61,12 @@ in
> [...]
>        type = types.bool;
> -      default = true;
> +      # SingularityCE requires SETUID for most things. Apptainer prefers user
> +      # namespaces, e.g. `apptainer exec --nv` would fail if built
> +      # `--with-suid`:
> +      # > `FATAL: nvidia-container-cli not allowed in setuid mode`
> +      default = cfg.packageOverriden.pname != "apptainer";
> +      defaultText = literalExpression ''config.services.singularity.packageOverriden.pname != "apptainer"'';

`projectName` is there to determine if it is called `"apptainer"` or "singularity". `pname` would sometimes be overridden with suffix added.

```suggestion
      default = cfg.packageOverriden.projectName != "apptainer";
      defaultText = literalExpression ''config.services.singularity.packageOverriden.projectName != "apptainer"'';
```
