From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 20:25:43 +0000
Message-ID: <376210.patch.39ed0504cbef@nixpkgs.nixlore.dev>
In-Reply-To: <376210@nixpkgs.nixlore.dev>
References: <376210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376210/commits/39ed0504cbeffa78db9d4e8f947e3da5025e4f28
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index dc0ed33f38fb..c531307d8587 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -132,6 +132,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.hostPlatform.isx86_64;
 
+  # TODO(@connorbaker):
+  # This is a quick fix to unblock builds broken by https://github.com/NixOS/nixpkgs/pull/370750.
+  # Fails due to dangling symlinks:
+  # bluez> ERROR: noBrokenSymlinks: the symlink $out/etc/bluetooth/main.conf points to a missing target /etc/bluetooth/main.conf
+  # bluez> ERROR: noBrokenSymlinks: the symlink $out/etc/bluetooth/input.conf points to a missing target /etc/bluetooth/input.conf
+  # bluez> ERROR: noBrokenSymlinks: the symlink $out/etc/bluetooth/network.conf points to a missing target /etc/bluetooth/network.conf
+  dontCheckForBrokenSymlinks = true;
+
   postInstall =
     let
       pythonPath = with python3Packages; [
