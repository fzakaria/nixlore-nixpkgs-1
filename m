From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Sun, 05 May 2024 12:26:00 +0000
Message-ID: <304476.rc1590299044@nixpkgs.nixlore.dev>
In-Reply-To: <304476.rc1590292676@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.rc1590292676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1590299044
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/0005-drop-scintilla-ime.patch b/pkgs/by-name/ae/aegisub/0005-drop-scintilla-ime.patch
> @@ -0,0 +1,327 @@
> +diff --git a/src/meson.build b/src/meson.build
> +index 1c97c0c85..b01ad5e90 100644
> +--- a/src/meson.build

It's difficult, upstream once [did so](https://github.com/arch1t3cht/Aegisub/commit/c487dd2bdbab58ad9f50da6624132165abd7a123) for it use private symbols link and so not compatible with wxWidgets dist, but then the repo's owner [revert it](https://github.com/arch1t3cht/Aegisub/commit/6dda04da9fd9b43a22266fdb1c4fa293b418e3db) because this breaks IME input in darwin.
I will abandon this patch and try to compile wxWidgets locally in Darwin to fix it.
