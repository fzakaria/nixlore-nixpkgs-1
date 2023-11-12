From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply review suggestions from @OPNA2608.
Date: Sun, 12 Nov 2023 17:17:24 +0000
Message-ID: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
In-Reply-To: <267080@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080/commits/76652adb6d520ec4257fb29935a7cc277fa9ffa3
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ouroboros/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
index 9ca48c1d8fd5..1ebfab489a9a 100644
--- a/pkgs/applications/networking/ouroboros/default.nix
+++ b/pkgs/applications/networking/ouroboros/default.nix
@@ -19,24 +19,27 @@ stdenv.mkDerivation rec {
     rev = version;
     hash = "sha256-r5IyWEdNDfrJnW8Th+pWvGVFHsxEp91IQomesLNADJI=";
   };
-  buildInputs = [
+  nativeBuildInputs = [
     cmake
+    pkg-config
+  ];
+  buildInputs = [
+    protobufc
     dnsutils
     fuse
     libgcrypt
     openssl
-    pkg-config
     protobuf
-    protobufc
     systemd
   ];
+  strictDeps = true;
   cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
   meta = {
     description = "A future network prototype descended from RINA";
     homepage = "https://ouroboros.rocks/";
     license = with lib.licenses; [
-      lgpl21 # library
-      gpl2 # daemons
+      lgpl21Only # library
+      gpl2Only # daemons
       bsd3 # tools
     ];
     maintainers = with lib.maintainers; [ twey ];
