From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Fri, 07 Jun 2024 11:44:11 +0000
Message-ID: <317309.rc1631083650@nixpkgs.nixlore.dev>
In-Reply-To: <317309.rc1630359640@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.rc1630359640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1631083650
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> +{
> +  lib,
> +  asar,
> +  binutils,
> +  commandLineArgs ? "",

This is useful for setting values like `--password-store="gnome-libsecret"`, which is sometimes necessary to overcome [safeStorage detection outside of predefined desktop environments](https://github.com/electron/electron/issues/39789). The only other way I've thought of setting a default CLI flag would be to override the whole `makeDesktopItem` in an overlay, which would be rather inconvenient.

I've seen [other chromium based packages do the same](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20--add-flags%20%24%7Blib.escapeShellArg%20commandLineArgs%7D&type=code), but I'm open to alternatives.
