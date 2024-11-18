From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 17:39:42 +0000
Message-ID: <356578.rc1847003757@nixpkgs.nixlore.dev>
In-Reply-To: <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1847003757
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-dark-mod/package.nix b/pkgs/by-name/th/the-dark-mod/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  runScript = writeShellApplication {
> +    name = "the-dark-mod";
> +    runtimeInputs = [ xorg.lndir ];
> +
> +    text = ''
> +      gameDir=''${XDG_DATA_HOME:-$HOME/.local/share}/darkmod
> +      mkdir -p "$gameDir"
> +      lndir -silent ${the-dark-mod-assets} "$gameDir"

What if the assets are updated (or a file gets removed): do stale links linger?
