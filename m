From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dri-pkgconfig-stub: init
Date: Fri, 06 Dec 2024 11:12:21 +0000
Message-ID: <362375.patch.fa8d4bd3d572@nixpkgs.nixlore.dev>
In-Reply-To: <362375@nixpkgs.nixlore.dev>
References: <362375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362375/commits/fa8d4bd3d572713fc4323c8709fcadfa9b91fef8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tiny stub that can be provided to things that just
want to know where to find DRI drivers for whatever reason
(looking at you, Chromium), so they don't have to pull in all
of Mesa.
---
 .../by-name/dr/dri-pkgconfig-stub/package.nix | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/dr/dri-pkgconfig-stub/package.nix

diff --git a/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix b/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix
new file mode 100644
index 000000000000..9b5b5265882a
--- /dev/null
+++ b/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  writeTextFile,
+  mesa,
+}:
+writeTextFile {
+  name = "dri-pkgconfig-stub";
+
+  text = ''
+    dridriverdir=${mesa.driverLink}/lib/dri
+
+    Name: dri
+    Version: ${mesa.version}
+    Description: Nixpkgs graphics driver path stub
+  '';
+
+  destination = "/lib/pkgconfig/dri.pc";
+
+  meta.badPlatforms = lib.platforms.darwin;
+}
