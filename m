From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Wed, 15 Oct 2025 23:13:04 +0000
Message-ID: <416567.rc2434189096@nixpkgs.nixlore.dev>
In-Reply-To: <416567.patch.6e6773c86287@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.patch.6e6773c86287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2434189096
X-GitHub-Login: SuperSandro2000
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

Maybe we want to replace that entire list and maybe function just with the hardcoded nix library.
