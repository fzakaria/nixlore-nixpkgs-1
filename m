From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: add desktop file
Date: Wed, 04 Jun 2025 11:47:59 +0000
Message-ID: <413875.rc2126406813@nixpkgs.nixlore.dev>
In-Reply-To: <413875.patch.5356518e99f8@nixpkgs.nixlore.dev>
References: <413875@nixpkgs.nixlore.dev> <413875.patch.5356518e99f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413875#discussion_r2126406813
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -50,6 +66,9 @@ stdenv.mkDerivation rec {
>        wrapProgram ${executableLoc} \
>          --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} \
>          --set QT_QPA_PLATFORM_PLUGIN_PATH "${qtbase}/lib/qt-6/plugins/platforms"
> +
> +      mkdir -p $out/share/applications
> +      cp -r "${desktopItem}/share/applications/" "$out/share"

Please uses `desktopItems` and add `copyDesktopItems` to the nativeBuildInputs. There is an example on how do to this here https://github.com/NixOS/nixpkgs/blob/ef2244e9a4a866334e560b967b5850c59b332686/doc/build-helpers/trivial-build-helpers.chapter.md?plain=1#L279
```suggestion
```
