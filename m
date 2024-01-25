From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 25 Jan 2024 03:41:39 +0000
Message-ID: <278969.rc1465806882@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1465185350@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1465185350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1465806882
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -79,7 +95,7 @@ buildGoModule rec {
>      substituteInPlace $out/etc/nvidia-container-runtime/config.toml \
>        --subst-var-by glibcbin ${lib.getBin glibc}
>  
> -    ln -s $out/bin/nvidia-container-{toolkit,runtime-hook}
> +    ln -s $out/bin/nvidia-container-runtime-hook $out/bin/nvidia-container-toolkit

AFAIU this is part of the "expected output files". I've added a link to the original script that uses this line.
