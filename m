From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 3.0.0 -> 3.5.3, add darwin platform
Date: Thu, 15 Feb 2024 19:51:00 +0000
Message-ID: <288608.rc1491563934@nixpkgs.nixlore.dev>
In-Reply-To: <288608.rc1491498450@nixpkgs.nixlore.dev>
References: <288608@nixpkgs.nixlore.dev> <288608.rc1491498450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288608#discussion_r1491563934
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
> @@ -2,43 +2,58 @@
> [...]
> -    pkg-config
> -    dbus
> -    wayland
> -    libX11
> -    udev
> -    libusb1
> +  patches = lib.optional stdenv.isDarwin [
> +    ./dont-fetch-asio.patch

What do you mean?
