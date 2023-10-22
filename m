From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: add .desktop and icons
Date: Sun, 22 Oct 2023 14:19:41 +0000
Message-ID: <262720.rc1367914180@nixpkgs.nixlore.dev>
In-Reply-To: <262720.patch.3635b263cae6@nixpkgs.nixlore.dev>
References: <262720@nixpkgs.nixlore.dev> <262720.patch.3635b263cae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262720#discussion_r1367914180
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -65,6 +65,18 @@ rustPlatform.buildRustPackage rec {
>      command = "czkawka_cli --version";
>    };
>  
> +  postInstall = ''
> +    # Install Icons
> +    install -D data/icons/com.github.qarmin.czkawka.svg \
> +      $out/share/icons/hicolor/scalable/apps/com.github.qarmin.czkawka.svg

```diff
-    install -D data/icons/com.github.qarmin.czkawka.svg \
-     $out/share/icons/hicolor/scalable/apps/com.github.qarmin.czkawka.svg
+    install -Dm444 -t $out/share/icons/hicolor/scalable/apps data/icons/com.github.qarmin.czkawka.svg
```
