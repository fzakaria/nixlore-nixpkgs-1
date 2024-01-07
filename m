From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Sun, 07 Jan 2024 16:16:47 +0000
Message-ID: <279235.rc1444032859@nixpkgs.nixlore.dev>
In-Reply-To: <279235.rc1443864009@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.rc1443864009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1444032859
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

Update: We should get it from `cfg.package`, since we are deciding on how to build `cfg.packageOverridden`.

```suggestion
      default = cfg.package.projectName != "apptainer";
      defaultText = literalExpression ''config.services.singularity.package.projectName != "apptainer"'';
```
