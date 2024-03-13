From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Wed, 13 Mar 2024 18:52:29 +0000
Message-ID: <295344.rc1523766006@nixpkgs.nixlore.dev>
In-Reply-To: <295344.patch.5857c130fcc6@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev> <295344.patch.5857c130fcc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#discussion_r1523766006
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -722,7 +722,7 @@ stdenv.mkDerivation (finalAttrs: {
>      addOpenGLRunpath ${placeholder "lib"}/lib/libavutil.so
>    ''
>    # https://trac.ffmpeg.org/ticket/10809
> -  + optionalString (versionAtLeast version "5.0" && withVulkan) ''
> +  + optionalString (versionAtLeast version "5.0" && withVulkan && !stdenv.hostPlatform.isMinGW) ''

Oh, this should probably be guarded behind isLinux instead as this .so patching is quite linux-specific.
