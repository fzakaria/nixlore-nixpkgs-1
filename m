From: "lk108" <lk108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Sat, 09 Mar 2024 21:43:33 +0000
Message-ID: <289642.rc1518669080@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517718983@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517718983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1518669080
X-GitHub-Login: lk108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    substituteInPlace deltatouch.desktop.in \
> +      --replace-fail 'Icon=assets/logo.svg' 'Icon=deltatouch'
> +
> +    # Make localisation work
> +    substituteInPlace qml/Main.qml \
> +      --replace-fail 'Component.onCompleted: {' 'Component.onCompleted: {
> +        i18n.domain = "deltatouch.lotharketterer"
> +        i18n.bindtextdomain("deltatouch.lotharketterer", "${placeholder "out"}/share/locale")'

With the first option you suggested, it works on Ubuntu Touch, but not on Nix. [Here's](https://codeberg.org/lk108/deltatouch/commit/b650643ae90a72a3d699eaf374094d279e8d7972) the corresponding commit.

On Nix, the define in C++ as set by cmake is `/nix/store/2az7rny9qv110fk57paxqwvpy7hj8l3l-deltatouch-1.4.0-unstable-2024-03-08/share/locale`, which actually contains the mo files in dirs such as `de/LC_MESSAGES/deltatouch.lotharketterer.mo`. Yet the translations are not used.
