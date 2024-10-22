From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shanggu-fonts: make installPhase more readable
Date: Tue, 22 Oct 2024 06:59:54 +0000
Message-ID: <350414.patch.84a9c957943d@nixpkgs.nixlore.dev>
In-Reply-To: <350414@nixpkgs.nixlore.dev>
References: <350414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350414/commits/84a9c957943d3e231a0b793853c5949dce95e666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in https://github.com/NixOS/nixpkgs/pull/350296/files#r1809338555 I was
scratching my head what is going on.
---
 pkgs/by-name/sh/shanggu-fonts/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sh/shanggu-fonts/package.nix b/pkgs/by-name/sh/shanggu-fonts/package.nix
index 1702dddba5ce..96d366dedf1f 100644
--- a/pkgs/by-name/sh/shanggu-fonts/package.nix
+++ b/pkgs/by-name/sh/shanggu-fonts/package.nix
@@ -23,12 +23,14 @@ let
         Sans = "sha256-x5z6GYsfQ+8a8W0djJTY8iutuLNYvaemIpdYh94krk0=";
         Serif = "sha256-3WK7vty3zZFNKkwViEsozU3qa+5hymYwXk6ta9AxmNM=";
       };
+
+  extraOutputs = builtins.attrNames source;
 in
 stdenvNoCC.mkDerivation {
   pname = "shanggu-fonts";
   inherit version;
 
-  outputs = [ "out" ] ++ builtins.attrNames source;
+  outputs = [ "out" ] ++ extraOutputs;
 
   nativeBuildInputs = [ p7zip ];
 
@@ -49,13 +51,10 @@ stdenvNoCC.mkDerivation {
       mkdir -p $out/share/fonts/truetype
     ''
     + lib.strings.concatLines (
-      lib.lists.forEach (builtins.attrNames source) (
-        name: (''
-          install -Dm444 ${name}/*.ttc -t $'' + name + ''/share/fonts/truetype
-          ln -s $'' + name + ''/share/fonts/truetype/*.ttc $out/share/fonts/truetype
-          ''
-        )
-      )
+      lib.lists.forEach extraOutputs (name: ''
+        install -Dm444 ${name}/*.ttc -t ${placeholder name}/share/fonts/truetype
+        ln -s "${placeholder name}" /share/fonts/truetype/*.ttc $out/share/fonts/truetype
+      '')
     ) + ''
       runHook postInstall
     '';
