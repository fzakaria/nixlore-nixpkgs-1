From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stratisd: 3.6.8 -> 3.7.1
Date: Tue, 08 Oct 2024 20:07:59 +0000
Message-ID: <347336.patch.c784cdce237e@nixpkgs.nixlore.dev>
In-Reply-To: <347336@nixpkgs.nixlore.dev>
References: <347336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347336/commits/c784cdce237e7c35685a0dd0a03828fd7262573e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stratis-storage/stratisd/compare/refs/tags/stratisd-v3.6.8...stratisd-v3.7.1
---
 pkgs/tools/filesystems/stratisd/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/stratisd/default.nix b/pkgs/tools/filesystems/stratisd/default.nix
index d6f532643d00..3ae78968bfb8 100644
--- a/pkgs/tools/filesystems/stratisd/default.nix
+++ b/pkgs/tools/filesystems/stratisd/default.nix
@@ -12,6 +12,7 @@
 , cryptsetup
 , util-linux
 , lvm2
+, python3
 , systemd
 , xfsprogs
 , thin-provisioning-tools
@@ -27,18 +28,18 @@
 
 stdenv.mkDerivation rec {
   pname = "stratisd";
-  version = "3.6.8";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = pname;
     rev = "refs/tags/stratisd-v${version}";
-    hash = "sha256-cYd2oy9reY8eWSdO98cVcz6/Z+MS26NY4U3UNVfMdbg=";
+    hash = "sha256-JevVIyNNkRuG1aH9yuBKwVlOgS67jJSoJDZQvpLsy/4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
-    hash = "sha256-1KzOKo5Q1uBqO3aCBYUJJxla4873AzrwoFPaNpKKFJU=";
+    hash = "sha256-n8gF8WuHwwPxZAggkJckBxfvb0r+jJDuTcj7KXjg4/Y=";
   };
 
   postPatch = ''
@@ -53,6 +54,8 @@ stdenv.mkDerivation rec {
       --replace-fail udevadm               "${systemd}/bin/udevadm"
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
@@ -71,6 +74,7 @@ stdenv.mkDerivation rec {
     util-linux
     systemd
     lvm2
+    (python3.withPackages (ps: [ ps.dbus-python ]))
   ];
 
   outputs = [ "out" "initrd" ];
