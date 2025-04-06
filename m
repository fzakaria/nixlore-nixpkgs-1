From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 20:40:21 +0000
Message-ID: <396271.rc2030264751@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030238890@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030238890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030264751
X-GitHub-Login: scriptod911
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

That makes sense, `desktop-file-edit` will fail anyway when it can't find the file. I'll remove that explicit `if [ ! -f ... ]` check before the `desktop-file-edit` calls as well. Thanks!
