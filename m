From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Sat, 17 Aug 2024 21:24:25 +0000
Message-ID: <319772.rc1720835876@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1720424509@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1720424509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720835876
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -32,6 +35,18 @@ function cdiGenerate {
>      --nvidia-ctk-path ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"}
>  }
>  
> -cdiGenerate | \
> -  ${lib.concatStringsSep " | " allJqMounts} > $RUNTIME_DIRECTORY/nvidia-container-toolkit.json
> +function additionalMount {

Yes, I'll work on a reimplementation of this logic with Python in future PR's, if that's fine with you.
