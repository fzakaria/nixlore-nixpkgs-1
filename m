From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wluma: add nix-update-script
Date: Tue, 14 May 2024 16:51:32 +0000
Message-ID: <311698.patch.bd826bb9bd8a@nixpkgs.nixlore.dev>
In-Reply-To: <311698@nixpkgs.nixlore.dev>
References: <311698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311698/commits/bd826bb9bd8a77cb16d311c1105ab1a9ad061518
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wluma/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
index 07142210c303..62acee20f9f2 100644
--- a/pkgs/tools/wayland/wluma/default.nix
+++ b/pkgs/tools/wayland/wluma/default.nix
@@ -7,6 +7,7 @@
 , pkg-config
 , udev
 , v4l-utils
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -44,6 +45,8 @@ rustPlatform.buildRustPackage rec {
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Automatic brightness adjustment based on screen contents and ALS";
     homepage = "https://github.com/maximbaz/wluma";
