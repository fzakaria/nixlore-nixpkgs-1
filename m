From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Thu, 11 Jul 2024 23:49:12 +0000
Message-ID: <323696.rc1674828899@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1668040772@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1668040772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1674828899
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    copyDesktopItems
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    systemd
> +  ];

I passed a fine comb and noticed that there was actually a lot more stuff that could be removed without affecting the build. I'm committing the bare minimum to get `lianad` + `liana-cli` to compile. That actually boils down to quite few dependencies, since all we need is a simple rust build.

Here's the diff of everything I'm removing:
```diff
diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
index 88502c9a1f61..1cb805a86639 100644
--- a/pkgs/by-name/li/lianad/package.nix
+++ b/pkgs/by-name/li/lianad/package.nix
@@ -2,34 +2,8 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, pkg-config
-, cmake
-, copyDesktopItems
-, makeDesktopItem
-, makeWrapper
-, expat
-, fontconfig
-, freetype
-, libGL
-, systemd
-, vulkan-loader
-, xorg
 }:
 
-let
-  runtimeLibs = [
-    expat
-    fontconfig
-    freetype
-    freetype.dev
-    libGL
-    vulkan-loader
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXi
-    xorg.libXrandr
-  ];
-in
 rustPlatform.buildRustPackage rec {
   pname = "lianad";
   version = "5.0"; # keep in sync with liana
@@ -43,18 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-6r8G4sO/aDO5VyJbmbdFz3W2b8ZmulXJZtnz8IAwcaU=";
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    copyDesktopItems
-    makeWrapper
-  ];
-
-  buildInputs = [
-    fontconfig
-    systemd
-  ];
-
   postInstall = ''
     install -Dm0644 ./contrib/lianad_config_example.toml $out/etc/liana/config.toml
   '';

```

This diff makes me wonder if some of these components could be also removed from the GUI package. For example, I don't get the point of `systemd`, since I can't identify anything that specifies an actual `systemd` service on the GUI package.

But that is probably work for a separate PR (maybe while upgrading for 6.0?).
