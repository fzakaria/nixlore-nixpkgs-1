From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: init at 0.8.9
Date: Fri, 07 Jun 2024 16:52:20 +0000
Message-ID: <315966.rc1631470611@nixpkgs.nixlore.dev>
In-Reply-To: <315966.rc1625234471@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev> <315966.rc1625234471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966#discussion_r1631470611
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -m755 -D hterm $out/bin/hterm
> +    install -m644 -D desktop/hterm.png $out/share/pixmaps/hterm.png
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ "desktop/hterm.desktop" ];

Usually, when the upstream project provides a file like that (desktop file, pkg-config file, wallpapers etc.), we either 
- use it as is 
- patch it, in case  it needs some fixups (like, say, `/usr/bin/hterm` being cited)
- ignore completely and create our own if the file is utterly broken :)

in this order of preference.

The `copyDesktopItems` hook is intended to be used in conjunction with `makeDesktopItem`, a template that receives inputs, checks them, emits a file in the Nix Store and copy this file to a certain destination.

Since they are meant to generate the files and deal with corner cases like interactions with other hooks and functions from Nixpkgs, they are naturally more complex.

There is no need to bring all this complexity just to copy a file already provided by upstream.

This would be similar to use rsync to copy a local file to a local directory. Too much complexity with no discernible benefit.
