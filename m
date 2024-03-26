From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-emoji: fix missing dependencies `xdotools` `wtype`
Date: Tue, 26 Mar 2024 14:04:56 +0000
Message-ID: <299158.rc1539306287@nixpkgs.nixlore.dev>
In-Reply-To: <299158.patch.5fdb5544b1d8@nixpkgs.nixlore.dev>
References: <299158@nixpkgs.nixlore.dev> <299158.patch.5fdb5544b1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299158#discussion_r1539306287
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-emoji/default.nix b/pkgs/applications/misc/rofi-emoji/default.nix
> @@ -55,6 +63,8 @@ stdenv.mkDerivation rec {
>      wl-clipboard
>      xclip
>      xsel
> +    xdotool
> +    wtype

Do these need to be in the `nativeBuildInputs` too, and not just added to the `PATH` as you did above? (If so, it'd be nice to guard them on the `waylandSupport` and `x11Support` flags, too.)
