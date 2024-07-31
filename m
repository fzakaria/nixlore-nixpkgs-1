From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] forgejo: move `checkPhase` inputs to `nativeCheckInputs`
Date: Wed, 31 Jul 2024 02:13:20 +0000
Message-ID: <331187.patch.69732cb11544@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187/commits/69732cb115442c9b90b14b91f8b7f1deb6378643
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 03a7b974d4ce..9d1896f9dbcc 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -57,11 +57,15 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     makeWrapper
-    git # checkPhase
-    openssh # checkPhase
   ];
+
   buildInputs = lib.optional pamSupport pam;
 
+  nativeCheckInputs = [
+    git
+    openssh
+  ];
+
   patches = [
     ./static-root-path.patch
   ];
