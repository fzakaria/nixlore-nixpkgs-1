From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:21:28 +0000
Message-ID: <396271.rc2029833221@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029833221
X-GitHub-Login: dtomvan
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

It is clearer to explicitly refer to `freedownloadmanager` or `fdm` when writing a phase, instead of recursively depending on `${pname}`. This also fixes the difference between `meta.mainProgram` and `$out/bin/freedownloadmanager`.
```suggestion
    mkdir -p $out/bin $out/opt/ $out/share/pixmaps

    cp -r opt/freedownloadmanager/ $out/opt/
    cp -r usr/share/* $out/share/

    ln -s $out/opt/freedownloadmanager/fdm $out/bin/fdm

    ln -s $out/opt/freedownloadmanager/icon.png $out/share/pixmaps/freedownloadmanager.png

    substituteInPlace $out/share/applications/freedownloadmanager.desktop \
      --replace "Exec=/opt/freedownloadmanager/fdm" "Exec=fdm" \
      --replace "Icon=/opt/freedownloadmanager/icon.png" "Icon=freedownloadmanager"

    echo "Attempting to manually remove optional SQL dependencies..."
    local sql_plugin_dir="$out/opt/freedownloadmanager/plugins/sqldrivers"
```
