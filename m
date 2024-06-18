From: "teidesu" <teidesu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Tue, 18 Jun 2024 10:04:07 +0000
Message-ID: <319825.rc1644192937@nixpkgs.nixlore.dev>
In-Reply-To: <319825.rc1642571153@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev> <319825.rc1642571153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#discussion_r1644192937
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -110,22 +111,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p "$out/bin"
> +      ln -s "$out/share/nekoray/nekoray" "$out/bin"
> +      install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
> +    '' else ''
> +      install_dir="$out/Applications/nekoray.app/Contents/MacOS"
> +
> +      mkdir -p $out/Applications
> +      cp -r nekoray.app $out/Applications

regarding this - i'm not entirely sure this is a good idea
most gui applications don't need to be in path, and if i symlink it to `bin/` it will inevitably end up there :c
it's somewhat of a necessary evil on linux, but on macos we have `/Applications`

to support `nix run`-ning maybe it's a better idea to do something like this?
```diff
@@ -121,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     '' else ''
       install_dir="$out/Applications/nekoray.app/Contents/MacOS"
 
-      mkdir -p $out/Applications
+      mkdir -p $out/Applications $out/bin
       cp -r nekoray.app $out/Applications
     ''}
 
@@ -164,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Qt based cross-platform GUI proxy configuration manager";
     homepage = "https://github.com/MatsuriDayo/nekoray";
     license = lib.licenses.gpl3Plus;
-    mainProgram = "nekoray";
+    mainProgram = if stdenv.isDarwin then "../Applications/nekoray.app/Contents/MacOS/nekoray" else "nekoray";
     maintainers = with lib.maintainers; [ tomasajt ];
   };
 })
```

though it definitely looks a bit hacky 🥴
