From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: substitute path in all desktop files and dbus service files
Date: Sun, 05 May 2024 01:26:34 +0000
Message-ID: <308725.rc1590189844@nixpkgs.nixlore.dev>
In-Reply-To: <308725.patch.bab0370ccaa9@nixpkgs.nixlore.dev>
References: <308725@nixpkgs.nixlore.dev> <308725.patch.bab0370ccaa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308725#discussion_r1590189844
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -38,10 +38,13 @@ symlinkJoin {
> [...]
>      rm $out/$autostart
> +    rm $out/$dbus
>      cp ${fcitx5}/$desktop $out/$desktop
> -    sed -i $out/$desktop -e "s|^Exec=.*|Exec=$out/bin/fcitx5|g"
> +    cp ${fcitx5}/$dbus $out/$dbus
> +    substituteInPlace $out/$desktop $out/$dbus --replace-fail ${fcitx5} $out
>      ln -s $out/$desktop $out/$autostart
>    '';

Would you like to update other desktop files to addons one as well, though they are the same thing now?
