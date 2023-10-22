From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: add .desktop and icons
Date: Sun, 22 Oct 2023 14:19:44 +0000
Message-ID: <262720.rc1367914198@nixpkgs.nixlore.dev>
In-Reply-To: <262720.patch.3635b263cae6@nixpkgs.nixlore.dev>
References: <262720@nixpkgs.nixlore.dev> <262720.patch.3635b263cae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262720#discussion_r1367914198
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -65,6 +65,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    install -D data/icons/com.github.qarmin.czkawka.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.github.qarmin.czkawka.svg
> +    install -D data/icons/com.github.qarmin.czkawka-symbolic.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.github.qarmin.czkawka-symbolic.svg
> +
> +    # Install Desktop Entry
> +    install -D data/com.github.qarmin.czkawka.desktop \
> +      $out/share/applications/com.github.qarmin.czkawka.desktop

We could also use `makeDesktopItem`, but I see no real mentioning in `doc`.

```diff
-    install -D data/com.github.qarmin.czkawka.desktop \
-      $out/share/applications/com.github.qarmin.czkawka.desktop
+    install -Dm444 -t $out/share/applications data/com.github.qarmin.czkawka.desktop
```
