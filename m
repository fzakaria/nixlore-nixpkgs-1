From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-direnv: migrate to by-name
Date: Sun, 10 Dec 2023 23:11:29 +0000
Message-ID: <273436.patch.ad03ffb6c0dd@nixpkgs.nixlore.dev>
In-Reply-To: <273436@nixpkgs.nixlore.dev>
References: <273436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273436/commits/ad03ffb6c0dd279032d2d0d11aba650001a20166
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-direnv/package.nix | 36 ++++++++++++++++++++++++++
 pkgs/tools/misc/nix-direnv/default.nix | 36 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-direnv/package.nix
 delete mode 100644 pkgs/tools/misc/nix-direnv/default.nix

diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix
new file mode 100644
index 000000000000..d4e461bb77e1
--- /dev/null
+++ b/pkgs/by-name/ni/nix-direnv/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nix
+}:
+stdenv.mkDerivation (finalAttrs:{
+  pname = "nix-direnv";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nix-direnv";
+    rev = finalAttrs.version;
+    hash = "sha256-rMQ+Nb6WqXm66g2TpF8E0Io9WBR0ve06MW8I759gl2M=";
+  };
+
+  # Substitute instead of wrapping because the resulting file is
+  # getting sourced, not executed:
+  postPatch = ''
+    sed -i "1a NIX_BIN_PREFIX=${nix}/bin/" direnvrc
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A fast, persistent use_nix implementation for direnv";
+    homepage    = "https://github.com/nix-community/nix-direnv";
+    license     = lib.licenses.mit;
+    platforms   = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ mic92 bbenne10 ];
+  };
+})
diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
deleted file mode 100644
index d4e461bb77e1..000000000000
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix
-}:
-stdenv.mkDerivation (finalAttrs:{
-  pname = "nix-direnv";
-  version = "2.5.1";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "nix-direnv";
-    rev = finalAttrs.version;
-    hash = "sha256-rMQ+Nb6WqXm66g2TpF8E0Io9WBR0ve06MW8I759gl2M=";
-  };
-
-  # Substitute instead of wrapping because the resulting file is
-  # getting sourced, not executed:
-  postPatch = ''
-    sed -i "1a NIX_BIN_PREFIX=${nix}/bin/" direnvrc
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "A fast, persistent use_nix implementation for direnv";
-    homepage    = "https://github.com/nix-community/nix-direnv";
-    license     = lib.licenses.mit;
-    platforms   = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ mic92 bbenne10 ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56dda5d65909..ae35dc5afe96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6109,8 +6109,6 @@ with pkgs;
 
   nfstrace = callPackage ../tools/networking/nfstrace { };
 
-  nix-direnv = callPackage ../tools/misc/nix-direnv { };
-
   nixel = callPackage ../tools/nix/nixel { };
 
   nix-output-monitor = callPackage ../tools/nix/nix-output-monitor { };
