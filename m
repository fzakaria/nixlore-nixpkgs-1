From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:25:38 +0000
Message-ID: <396271.rc2029833963@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2029833221@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2029833221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029833963
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    ln -s $out/opt/${pname}/icon.png $out/share/pixmaps/${pname}.png
> +
> +    substituteInPlace $out/share/applications/freedownloadmanager.desktop \
> +      --replace "Exec=/opt/freedownloadmanager/fdm" "Exec=${pname}" \
> +      --replace "Icon=/opt/freedownloadmanager/icon.png" "Icon=${pname}"
> +
> +    echo "Attempting to manually remove optional SQL dependencies..."
> +    local sql_plugin_dir="$out/opt/${pname}/plugins/sqldrivers"

Thank you for that, I suppose that is clearer. Also thank you for the varia suggestion, I did not know of that application.

I also appreciate how it makes the link target $out/bin/fdm directly match the meta.mainProgram value.

I will be rebasing the commits as well haha.
