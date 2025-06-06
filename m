From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 12:11:25 +0000
Message-ID: <414472.rc2132080878@nixpkgs.nixlore.dev>
In-Reply-To: <414472.patch.9149a3a6ed14@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev> <414472.patch.9149a3a6ed14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#discussion_r2132080878
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -51,23 +51,30 @@
>    libudevSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
>    sndioSupport ? false,
>    testSupport ? true,
> +  traySupport ? true,
>    waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
>    x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
> +  zenitySupport ? false, # sdl3 will default to dbus and fail gracefully if zenity is not available.

Maybe provide an alternative for those who consider using an override
```suggestion
  zenitySupport ? false, # sdl3 will default to dbus and fail gracefully if zenity is not available. sdl3 can still use zenity if available in PATH.
```
