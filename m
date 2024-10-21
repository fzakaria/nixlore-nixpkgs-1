From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: nvidia driver: don't enable, assert enabled
Date: Mon, 21 Oct 2024 21:03:47 +0000
Message-ID: <350339.rc1809532996@nixpkgs.nixlore.dev>
In-Reply-To: <350339.rc1809525669@nixpkgs.nixlore.dev>
References: <350339@nixpkgs.nixlore.dev> <350339.rc1809525669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350339#discussion_r1809532996
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -78,6 +78,11 @@
>    };
>  
>    config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
> +    assertions = [
> +      { assertion = !config.hardware.nvidia.open;
> +        message = "nvidia-container-toolkit requires the unfree Nvidia driver (set hardware.nvidia.open = false)";

Yes, this is a better solution. Let me update the PR.
