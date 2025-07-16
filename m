From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 19:13:18 +0000
Message-ID: <421088.rc2211337246@nixpkgs.nixlore.dev>
In-Reply-To: <421088.rc2210914956@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.rc2210914956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2211337246
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -129,137 +128,191 @@
> [...]
> +        path = "${lib.getExe' pkgs.nvidia-container-toolkit "nvidia-ctk"}"
> +      '';
> +
> +      virtualisation.docker = {
> +        daemon.settings = {
> +          default-runtime = "nvidia";
> +          runtimes.nvidia = {
> +            path = "${lib.getOutput "tools" config.hardware.nvidia-container-toolkit.package}/bin/nvidia-container-runtime";

Oh, good point, thanks! An oversight from my side, I did add the package attribute at the end, and I did forget to update these references.
