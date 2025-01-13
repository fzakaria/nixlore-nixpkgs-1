From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ruffle-bin: wip: add preliminary darwin support
Date: Mon, 13 Jan 2025 18:32:33 +0000
Message-ID: <373520.patch.f3a7d2109970@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520/commits/f3a7d21099709aed8dcdba5e7fe7a548a5bda71d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though one issue with this is that merely linking to the binary
inside the bundle for the bin binary doesn't work very well since then
it will later fail to find resources in the application bundle and
crash during some operations. So actually it should be a wrapper that
does something akin to open $out/Applications/Ruffle.app, but I'm not
sure the most idiomatic way to do this on Darwin. I'll check it out
after work probably.
---
 pkgs/by-name/ru/ruffle-bin/package.nix | 27 +++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
index febdf723b4d0..6551b6e11289 100644
--- a/pkgs/by-name/ru/ruffle-bin/package.nix
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -84,7 +84,32 @@ let
   });
 
   # TODO: Add Darwin support.
-  darwin = null;
+  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      meta
+      ;
+
+    src = fetchurl {
+      url = "${urlPrefix finalAttrs.version}-macos-universal.tar.gz";
+      hash = "sha256-q252R1IVhfa4YC/pwhxK/EEz7/3NOy2uwkMdtKIZE/Q=";
+    };
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      cp -R Ruffle.app "$out/Applications"
+
+      mkdir -p $out/bin
+      ln -s "$out/Applications/Ruffle.app/Contents/MacOS/ruffle" "$out/bin/ruffle"
+
+      runHook postInstall
+    '';
+  });
 
   meta = {
     description = "Nightly pre-built binary release of ruffle, the Adobe Flash Player emulator";
