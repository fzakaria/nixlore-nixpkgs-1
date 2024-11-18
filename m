From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 17:40:43 +0000
Message-ID: <356578.rc1847005052@nixpkgs.nixlore.dev>
In-Reply-To: <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1847005052
X-GitHub-Login: ambroisie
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

I assume this is for the assets? If so, why can't it just directly point to the nix store and instead need linking into `XDG_DATA_HOME`?
