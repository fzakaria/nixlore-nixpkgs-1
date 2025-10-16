From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Thu, 16 Oct 2025 21:39:53 +0000
Message-ID: <416567.rc2437531278@nixpkgs.nixlore.dev>
In-Reply-To: <416567.rc2434189096@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.rc2434189096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2437531278
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch b/pkgs/development/python-modules/streamcontroller-streamdeck/hardcode-libusb.patch
> @@ -0,0 +1,13 @@
> [...]
> + 
> +             search_library_names = {
> +                 "Windows": ["hidapi.dll", "libhidapi-0.dll", "./hidapi.dll"],
> +-                "Linux": ["libhidapi-libusb.so", "libhidapi-libusb.so.0"],
> ++                "Linux": ["@libusb@"],
> +                 "Darwin": ["libhidapi.dylib"],
> +                 "FreeBSD": ["libhidapi.so"],
> +             }

I would prefer to keep it in sync with the approach used by `pkgs/development/python-modules/streamdeck/default.nix` (which this package forked from). I can try fix both of them if you prefer
