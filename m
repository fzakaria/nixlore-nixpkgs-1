From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 23:40:27 +0000
Message-ID: <277221.rc1441098029@nixpkgs.nixlore.dev>
In-Reply-To: <277221.patch.a880b5065d1e@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.patch.a880b5065d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1441098029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12101,11 +12101,11 @@ with pkgs;
> [...]
> -  pinentry-gtk2 = (lib.getOutput "gtk2" pinentry);
> -  pinentry-qt = (lib.getOutput "qt" pinentry);
> -  pinentry-gnome = (lib.getOutput "gnome3" pinentry);
> +  pinentry-curses = pinentry.override { enabledFlavors = [ "curses" ]; };
> +  pinentry-emacs = pinentry.override { enabledFlavors = [ "emacs" ]; };
> +  pinentry-gtk2 = pinentry.override { enabledFlavors = [ "gtk2" ]; };
> +  pinentry-qt = pinentry.override { enabledFlavors = [ "qt" ]; };
> +  pinentry-gnome3 = pinentry.override { enabledFlavors = [ "gnome3" ]; };

I vaguely recall that curses was supposed to be a fallback, if gui could not be started. But now the only reference I found is https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334303343, which is not very informative.
