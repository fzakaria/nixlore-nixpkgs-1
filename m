From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] didder: 1.2.0 -> 1.3.0
Date: Wed, 20 Dec 2023 23:45:43 +0000
Message-ID: <275746.patch.c45865e0869b@nixpkgs.nixlore.dev>
In-Reply-To: <275746@nixpkgs.nixlore.dev>
References: <275746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275746/commits/c45865e0869b5a915fb4113d522d16587e5041da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/didder/package.nix     | 34 ++++++++++++++++++++++++++
 pkgs/tools/graphics/didder/default.nix | 34 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/di/didder/package.nix
 delete mode 100644 pkgs/tools/graphics/didder/default.nix

diff --git a/pkgs/by-name/di/didder/package.nix b/pkgs/by-name/di/didder/package.nix
new file mode 100644
index 000000000000..3862c1599686
--- /dev/null
+++ b/pkgs/by-name/di/didder/package.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub, pandoc }:
+
+buildGoModule rec {
+  pname = "didder";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "makew0rld";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-wYAudEyOLxbNfk4M720absGkuWXcaBPyBAcmBNBaaWU=";
+  };
+
+  vendorHash = "sha256-UD90N3nE3H9GSdVhGt1zfCk8BhPaToKGu4i0zP0Lb3Q=";
+
+  nativeBuildInputs = [ pandoc ];
+
+  postBuild = ''
+    make man
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    gzip -c didder.1 > $out/share/man/man1/didder.1.gz
+  '';
+
+  meta = src.meta // {
+    description =
+      "An extensive, fast, and accurate command-line image dithering tool";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "didder";
+  };
+}
diff --git a/pkgs/tools/graphics/didder/default.nix b/pkgs/tools/graphics/didder/default.nix
deleted file mode 100644
index 10e97e356daf..000000000000
--- a/pkgs/tools/graphics/didder/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, pandoc }:
-
-buildGoModule rec {
-  pname = "didder";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "makew0rld";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-S1j2TdV0XCrSc7Ua+SdY3JJoWgnFuAMGhUinTKO2Xh4=";
-  };
-
-  vendorHash = "sha256-TEp1YrQquqdEMVvZaNsEB1H/DZsTYmRL257RjQF2JqM=";
-
-  nativeBuildInputs = [ pandoc ];
-
-  postBuild = ''
-    make man
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/man/man1
-    gzip -c didder.1 > $out/share/man/man1/didder.1.gz
-  '';
-
-  meta = src.meta // {
-    description =
-      "An extensive, fast, and accurate command-line image dithering tool";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ehmry ];
-    mainProgram = "didder";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9ccb48c3e35..515fc441b6b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5099,8 +5099,6 @@ with pkgs;
 
   dibbler = callPackage ../tools/networking/dibbler { };
 
-  didder = callPackage ../tools/graphics/didder { };
-
   dieharder = callPackage ../tools/security/dieharder { };
 
   diesel-cli = callPackage ../development/tools/diesel-cli {
