From: "Alex Jackson" <contact@ajaxbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] edl: add udev rules to package
Date: Mon, 01 Jul 2024 20:03:44 +0000
Message-ID: <323878.patch.f4fc02ef9d22@nixpkgs.nixlore.dev>
In-Reply-To: <323878@nixpkgs.nixlore.dev>
References: <323878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323878/commits/f4fc02ef9d22e8c8c5338501bea1a6a9b9848757
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds udev rules to $out, for consumption my NixOS's
services.udev.packages
---
 pkgs/development/embedded/edl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
index b645d55c77b1..5f6e2815bcd8 100644
--- a/pkgs/development/embedded/edl/default.nix
+++ b/pkgs/development/embedded/edl/default.nix
@@ -35,6 +35,12 @@ python3Packages.buildPythonPackage {
     sed -i '/'usb'/d' setup.py
   '';
 
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp $src/Drivers/50-android.rules $out/etc/udev/rules.d/50-android.rules
+    cp $src/Drivers/51-edl.rules $out/etc/udev/rules.d/51-edl.rules
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/bkerler/edl";
     description = "Qualcomm EDL tool (Sahara / Firehose / Diag)";
