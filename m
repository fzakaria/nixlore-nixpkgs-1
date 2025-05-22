From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: reenable OpenGL on darwin
Date: Thu, 22 May 2025 07:48:39 +0000
Message-ID: <409525.rc2101882241@nixpkgs.nixlore.dev>
In-Reply-To: <409525.rc2101461652@nixpkgs.nixlore.dev>
References: <409525@nixpkgs.nixlore.dev> <409525.rc2101461652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409525#discussion_r2101882241
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -39,7 +39,7 @@
>    ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
>    jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
>    libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> -  openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
> +  openglSupport ? !stdenv.hostPlatform.isWindows,

Also, why `!isWindows`? Windows has OpenGL, even if we currently don't.
