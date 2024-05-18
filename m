From: "noxxious" <noxxious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: 2.42.11 -> 2.42.12
Date: Sat, 18 May 2024 17:27:22 +0000
Message-ID: <312036.c2118891199@nixpkgs.nixlore.dev>
In-Reply-To: <312036@nixpkgs.nixlore.dev>
References: <312036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312036#issuecomment-2118891199
X-GitHub-Login: noxxious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi, @jtojnar Could you as well add the meson options 
	```(lib.mesonEnable "others" true)
    (lib.mesonOption "builtin_loaders" "all")``` these would result in older default bundling of extra  loaders, as some libs like Eclipse SWT relies on gdk-pixbuf to load BMP's and XPM's and actually breaks their functionality, i.e. currently [Achi](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/archi/default.nix) is broken due to this.
