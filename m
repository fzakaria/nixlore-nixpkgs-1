From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: substitute path in all desktop files and dbus service files
Date: Wed, 08 May 2024 15:05:19 +0000
Message-ID: <308725.rc1594200658@nixpkgs.nixlore.dev>
In-Reply-To: <308725.patch.bab0370ccaa9@nixpkgs.nixlore.dev>
References: <308725@nixpkgs.nixlore.dev> <308725.patch.bab0370ccaa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308725#discussion_r1594200658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -36,13 +36,14 @@ symlinkJoin {
> [...]
> -    rm $out/$desktop
> -    rm $out/$autostart
> -    cp ${fcitx5}/$desktop $out/$desktop
> -    sed -i $out/$desktop -e "s|^Exec=.*|Exec=$out/bin/fcitx5|g"
> -    ln -s $out/$desktop $out/$autostart
> +    pushd $out
> +    grep_dirs=(share/applications etc/xdg/autostart share/dbus-1/services)
> +    grep -Rl --include=\*.{desktop,service} "''${grep_dirs[@]}" -e ${fcitx5} | while read -r file; do

```suggestion
    grep -Rl --include=\*.{desktop,service} share/applications etc/xdg/autostart share/dbus-1/services -e ${fcitx5} | while read -r file; do
```
we can really easily avoid quoting hell here
