From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: add option to enable dbus-based tools (gpio-manager + gpiocli)
Date: Tue, 13 Jan 2026 17:26:55 +0000
Message-ID: <425547.rc2687391817@nixpkgs.nixlore.dev>
In-Reply-To: <425547.patch.b4faedbe7913@nixpkgs.nixlore.dev>
References: <425547@nixpkgs.nixlore.dev> <425547.patch.b4faedbe7913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425547#discussion_r2687391817
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
> @@ -25,9 +28,17 @@ stdenv.mkDerivation rec {
> [...]
> +      libgudev
> +      glib
> +    ];
> +
>    configureFlags = [
>      "--enable-tools=${if enable-tools then "yes" else "no"}"
>      "--enable-bindings-cxx"
> +    "--enable-dbus=${if enable-dbus then "yes" else "no"}"

```suggestion
    (lib.enableFeature enable-dbus "dbus")
```
