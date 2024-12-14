From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sat, 14 Dec 2024 07:52:21 +0000
Message-ID: <326699.rc1884964159@nixpkgs.nixlore.dev>
In-Reply-To: <326699.rc1882761991@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.rc1882761991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1884964159
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +  wayland-scanner,
> +  xorg,
> +  zenity,
> +  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  drmSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
> +  jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,

Then please remove it. It's a huge amount of complexity and basically none of this actually needs to be conditional.
