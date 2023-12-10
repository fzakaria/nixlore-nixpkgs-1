From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 11:14:45 +0000
Message-ID: <272353.rc1421730534@nixpkgs.nixlore.dev>
In-Reply-To: <272353.rc1421727771@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.rc1421727771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421730534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,82 @@
> [...]
>  
> -  patches = lib.optionals stdenv.isDarwin [
> -    # https://github.com/libproxy/libproxy/pull/189
> +  patches = [
>      (fetchpatch {
> -      url = "https://github.com/libproxy/libproxy/commit/4331b9db427ce2c25ff5eeb597bec4bc35ed1a0b.patch";
> -      sha256 = "sha256-uTh3rYVvEke1iWVHsT3Zj2H1F+gyLrffcmyt0JEKaCA=";
> +      url = "https://github.com/libproxy/libproxy/pull/261/commits/fe64d1f56b7695bbc8ccb31a34546bc289a4c44d.patch";

Actually we can just do 

```patch
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -32,20 +32,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-qdYB6HJkgboS8kkTvTqLy6Z3JYY5SOJsRl6nZM0iuvw=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/libproxy/libproxy/pull/261/commits/fe64d1f56b7695bbc8ccb31a34546bc289a4c44d.patch";
-      hash = "sha256-X13rXtmWvssdxy795Ag+2op1vUpEqt6+aicR64zKQnQ=";
-    })
-  ];
-
-  postPatch = ''
-    # prevent meson from installing git hooks...
-    # https://github.com/libproxy/libproxy/issues/262
-    echo -e "#!${lib.getExe bash}\nexit 0" > data/install-git-hook.sh
-    chmod +x data/install-git-hook.sh
-  '';
-
   nativeBuildInputs = [
     gi-docgen
     gobject-introspection
@@ -68,6 +54,14 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
   ]);
 
+  postPatch = ''
+    # Fix running script that will try to install git hooks.
+    # Though it will not do anything since we do not keep .git/ directory.
+    # https://github.com/libproxy/libproxy/issues/262
+    chmod +x data/install-git-hook.sh
+    patchShebangs data/install-git-hook.sh
+  '';
+
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
```
