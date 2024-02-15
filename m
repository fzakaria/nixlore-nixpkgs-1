From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 3.0.0 -> 3.5.3, add darwin platform
Date: Thu, 15 Feb 2024 19:48:18 +0000
Message-ID: <288608.rc1491559816@nixpkgs.nixlore.dev>
In-Reply-To: <288608.rc1491498450@nixpkgs.nixlore.dev>
References: <288608@nixpkgs.nixlore.dev> <288608.rc1491498450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288608#discussion_r1491559816
X-GitHub-Login: dit7ya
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

I added a comment explaining the patch but I don't think other suggestions are applicable.
