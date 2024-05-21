From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-beta: 7.0.0-65 -> 7.0.0-83
Date: Tue, 21 May 2024 08:06:52 +0000
Message-ID: <313107.rc1607842839@nixpkgs.nixlore.dev>
In-Reply-To: <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
References: <313107@nixpkgs.nixlore.dev> <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313107#discussion_r1607842839
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
> @@ -122,15 +95,28 @@ stdenv.mkDerivation rec {
> [...]
>        install -Dm444 icons/icon$size.png \
>          $out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png
>      done
>      install -Dm444 icons/symbolic.svg \
> -        $out/share/icons/hicolor/symbolic/apps/zotero-symbolic.svg
> +      $out/share/icons/hicolor/symbolic/apps/zotero-symbolic.svg
> +
> +    for executable in \

Patchelfing of output binaries should happen in fixup, regardless of whether it's automatic via `autoPatchelfHook` or manual
