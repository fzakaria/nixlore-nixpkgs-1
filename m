From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 12:15:30 +0000
Message-ID: <414472.rc2132087158@nixpkgs.nixlore.dev>
In-Reply-To: <414472.rc2132080878@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev> <414472.rc2132080878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#discussion_r2132087158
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

perhaps also this, considering this is about hermeticity and not _support_
```suggestion
  withZenity ? false, # sdl3 will default to dbus and fail gracefully if zenity is not available.
```

discussed in https://github.com/NixOS/rfcs/pull/169 although not merged or active
