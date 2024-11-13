From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdnf: fixup support for rpm >= 4.19
Date: Wed, 13 Nov 2024 20:36:01 +0000
Message-ID: <355750.patch.ba0feae0144c@nixpkgs.nixlore.dev>
In-Reply-To: <355750@nixpkgs.nixlore.dev>
References: <355750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355750/commits/ba0feae0144c1e8ef04cfcb7249caf164d983803
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdnf/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/td/tdnf/package.nix b/pkgs/by-name/td/tdnf/package.nix
index 745f6af0eeee..315b53a8fe2f 100644
--- a/pkgs/by-name/td/tdnf/package.nix
+++ b/pkgs/by-name/td/tdnf/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch2
 , cmake
 , curl
 , gpgme
@@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-p9g+b7Fqq8V6QSaikEQMMHWqBf4UtRA9a/VtH+s5JUM=";
   };
 
+  patches = [
+    # Support for rpm >= 4.19
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/vmware/tdnf/pull/410.patch";
+      hash = "sha256-p/ix5O1J/lj2fw7qJokT+wPN4ROoulnVqByfxgFvuEo=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
