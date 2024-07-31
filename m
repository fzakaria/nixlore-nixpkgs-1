From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 09:22:52 +0000
Message-ID: <331071.rc1698195856@nixpkgs.nixlore.dev>
In-Reply-To: <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1698195856
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -256,7 +256,11 @@ in
> [...]
>          runtimes = mkIf cfg.enableNvidia {
>            nvidia = {
> -            path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";
> +            # Use the legacy nvidia-container-runtime wrapper to allow
> +            # the `--runtime=nvidia` approach to expose
> +            # GPU's. Starting with Docker > 25, CDI can be used
> +            # instead, removing the need for runtime wrappers.
> +            path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime.legacy";

getExe'
