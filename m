From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Tue, 15 Apr 2025 09:50:10 +0000
Message-ID: <367769.rc2044135233@nixpkgs.nixlore.dev>
In-Reply-To: <367769.patch.71f11f66a0cc@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev> <367769.patch.71f11f66a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#discussion_r2044135233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -104,7 +103,7 @@ buildGoModule rec {
>          --prefix PATH : ${libnvidia-container}/bin
>  
>        mkdir -p $tools/bin
> -      mv $out/bin/{containerd,crio,docker,nvidia-toolkit,toolkit} $tools/bin
> +      mv $out/bin/{nvidia-cdi-hook,nvidia-container-runtime.cdi,nvidia-container-runtime-hook,nvidia-container-runtime.legacy} $tools/bin

Nit for the future: what if we override `src` with a revision where some of these do not exist?
