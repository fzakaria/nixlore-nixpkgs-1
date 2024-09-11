From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Wed, 11 Sep 2024 09:57:59 +0000
Message-ID: <339874.rc1753876462@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1753876462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -52,22 +61,28 @@ stdenv.mkDerivation {
> [...]
> -    --prefix LD_LIBRARY_PATH : ${libglvnd}/lib \
> -    --prefix PATH : ${wrapperDir} \
> -    --suffix PATH : $out/bin
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          libGL
> +          libglvnd
> +          addDriverRunpath.driverLink

Can we avoid adding so many libraries to LD_LIBRARY_PATH?
