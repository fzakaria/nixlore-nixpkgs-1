From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 19:26:55 +0000
Message-ID: <396271.rc2030238890@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030238890
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      echo "ERROR: usr/share/applications directory not found after unpack!"
> +      exit 1
> +    fi
> +
> +    ln -s $out/opt/freedownloadmanager/fdm $out/bin/fdm
> +    ln -s $out/opt/freedownloadmanager/icon.png $out/share/pixmaps/freedownloadmanager.png
> +
> +    local desktopFile="$out/share/applications/freedownloadmanager.desktop"

Same goes for here. If you `cp usr/share/applications/freedownloadmanager.desktop $out/share/applications` and that file doesn't exist, the build fails automatically.
