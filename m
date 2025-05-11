From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brightnessctl: add withSystemd option
Date: Sun, 11 May 2025 20:01:42 +0000
Message-ID: <406260.patch.12d429288490@nixpkgs.nixlore.dev>
In-Reply-To: <406260@nixpkgs.nixlore.dev>
References: <406260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406260/commits/12d429288490d16f8da36f176fed1e801c929d90
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brightnessctl/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/brightnessctl/package.nix b/pkgs/by-name/br/brightnessctl/package.nix
index 843af6877465..c1ed3d285202 100644
--- a/pkgs/by-name/br/brightnessctl/package.nix
+++ b/pkgs/by-name/br/brightnessctl/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   systemd,
   coreutils,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,16 +30,14 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "PREFIX="
     "DESTDIR=$(out)"
-    "ENABLE_SYSTEMD=1"
-  ];
+  ] ++ lib.optional withSystemd "ENABLE_SYSTEMD=1";
 
   installTargets = [
     "install"
-    "install_udev_rules"
-  ];
+  ] ++ lib.optional withSystemd "install_udev_rules";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ systemd ];
+  buildInputs = lib.optional withSystemd systemd;
 
   meta = with lib; {
     homepage = "https://github.com/Hummer12007/brightnessctl";
