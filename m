From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_python: fix failing build
Date: Wed, 02 Oct 2024 18:35:06 +0000
Message-ID: <345992.patch.e65e4e62a43f@nixpkgs.nixlore.dev>
In-Reply-To: <345992@nixpkgs.nixlore.dev>
References: <345992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345992/commits/e65e4e62a43f3eb824b27510b1d31e0d1a6026d8
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
index bebd1278acc2..aa18edfa2d1f 100644
--- a/pkgs/servers/http/apache-modules/mod_python/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_python/default.nix
@@ -4,7 +4,7 @@
   lib,
   libintl,
   nix-update-script,
-  python3,
+  python3Packages,
   stdenv,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     apacheHttpd
-    python3
+    python3Packages.distutils
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libintl
   ];
