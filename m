From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 18:07:33 +0000
Message-ID: <356578.rc1847040799@nixpkgs.nixlore.dev>
In-Reply-To: <356578.rc1847005052@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.rc1847005052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1847040799
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-dark-mod/package.nix b/pkgs/by-name/th/the-dark-mod/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      export LD_LIBRARY_PATH=${libPath}:$LD_LIBRARY_PATH
> +
> +      # I don't know why openal-soft doesn't detect this by itself, but without
> +      # this there is no audio :p
> +      export ALSOFT_CONF=$gameDir/alsoft.ini
> +
> +      ${lib.getExe the-dark-mod-unwrapped} \
> +        +set fs_basepath "$gameDir" \

It really wants to write things directly next to itself, or to the game data folder. Internal comments indicate that `fs_gamepath` is *supposed* to be read-only but that's just not the case after very extensive testing

(I've genuinely wasted ~3-4 hours trying to coax it into working. It just doesn't.)
