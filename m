From: "Peter Dragos" <15849936+dragospe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_4: add `watchman` run-time dependency
Date: Tue, 29 Apr 2025 17:59:06 +0000
Message-ID: <402874.patch.a48faa434fd4@nixpkgs.nixlore.dev>
In-Reply-To: <402874@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874/commits/a48faa434fd4d10c301dc2d3f1b362236025db72
X-GitHub-Login: dragospe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index b1d9a336de53..9f90448e234e 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -5,6 +5,7 @@
   versionCheckHook,
   autoPatchelfHook,
   makeWrapper,
+  watchman,
 }:
 let
   version = "4.1.4";
@@ -53,9 +54,9 @@ stdenv.mkDerivation {
 
   # libstdc++.so.6 for @parcel/watcher
   postFixup = ''
-    wrapProgram $out/bin/tailwindcss --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
-    }
+    wrapProgram $out/bin/tailwindcss \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
+      --prefix PATH : ${watchman}/bin
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
