From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 25 Jan 2024 03:43:14 +0000
Message-ID: <278969.rc1465807528@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1465188304@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1465188304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1465807528
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -26,26 +27,41 @@ let
> [...]
> -    # replace the default hookDefaultFilePath to the $out path
> -    substituteInPlace cmd/nvidia-container-runtime/main.go \
> -      --replace '/usr/bin/nvidia-container-runtime-hook' '${placeholder "out"}/bin/nvidia-container-runtime-hook'
> +    # Replace the default hookDefaultFilePath to the $out path and override
> +    # default ldconfig locations to the one in nixpkgs.
> +
> +    substituteInPlace internal/config/config.go \
> +      --replace '/usr/bin/nvidia-container-runtime-hook' '${placeholder "out"}/bin/nvidia-container-runtime-hook' \

Used the proposed version with double quotes as it seems easier to read.
