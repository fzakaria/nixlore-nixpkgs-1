From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libblockdev: 3.1.1 -> 3.2.1
Date: Sat, 09 Nov 2024 08:40:22 +0000
Message-ID: <354711.patch.56197afc1422@nixpkgs.nixlore.dev>
In-Reply-To: <354711@nixpkgs.nixlore.dev>
References: <354711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354711/commits/56197afc1422dd0f227085b23d31bbf8becccf0d
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblockdev/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index 7aebb5159bc3..f64d7bca737b 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -28,17 +28,19 @@
 , e2fsprogs
 , libnvme
 , keyutils
+, libatasmart
+, json-glib
 , nix-update-script
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblockdev";
-  version = "3.1.1";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "storaged-project";
     repo = "libblockdev";
-    rev = "${finalAttrs.version}-1";
-    hash = "sha256-WCMedMkaMMhZbB3iJu3c+CTT3AvOjzOSYP45J+NQEDQ=";
+    rev = finalAttrs.version;
+    hash = "sha256-85vfHHR6WqSPCW1QmD3HccIpOqNYrx1PDjTh297VA1A=";
   };
 
   outputs = [ "out" "dev" "devdoc" "python" ];
@@ -71,8 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     e2fsprogs
     glib
     gptfdisk
+    json-glib
     keyutils
     kmod
+    libatasmart
     libbytesize
     libndctl
     libnvme
