From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.audiotags: add 1.4.2
Date: Sat, 15 Feb 2025 17:55:36 +0000
Message-ID: <382371.patch.364a0a6dc5d3@nixpkgs.nixlore.dev>
In-Reply-To: <382371@nixpkgs.nixlore.dev>
References: <382371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382371/commits/364a0a6dc5d3ac13fe6b5bd14f45be88a46e696d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/audiotags/default.nix   | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix b/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix
index e62eeddf0a24..afe240f484aa 100644
--- a/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix
@@ -12,14 +12,15 @@ let
     inherit version src;
 
     postPatch = ''
-      cp ${cargoLock.lockFile} Cargo.lock
+      cp --no-preserve=mode ${cargoLock.lockFile} Cargo.lock
     '';
 
     sourceRoot = "${src.name}/rust";
 
-    cargoLock =
-      {
-        _1_4_1.lockFile = ./Cargo-1.4.1.lock;
+    cargoLock.lockFile =
+      rec {
+        _1_4_2 = _1_4_1;
+        _1_4_1 = ./Cargo-1.4.1.lock;
       }
       .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
         Unsupported version of pub 'audiotags': '${version}'
