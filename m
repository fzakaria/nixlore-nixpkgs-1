From: "Robin Krahl" <robin.krahl@ireas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-udev-rules: 1.0.0 -> 1.1.0
Date: Tue, 14 Jan 2025 23:26:47 +0000
Message-ID: <373884.patch.e3a0319fea63@nixpkgs.nixlore.dev>
In-Reply-To: <373884@nixpkgs.nixlore.dev>
References: <373884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373884/commits/e3a0319fea6377d8945ff81ab82ceafc430fbcab
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release adds rules for compatibility with applications using the
libusb backend for hidapi.

Release notes: https://github.com/Nitrokey/nitrokey-udev-rules/releases/tag/v1.1.0
---
 pkgs/by-name/ni/nitrokey-udev-rules/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
index 91a559503682..c5c81eb19c81 100644
--- a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
+++ b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
@@ -6,15 +6,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nitrokey-udev-rules";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-udev-rules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uq1+YQg+oe5UFphpy1AdxEYaPFyRle6ffYOPoU6Li28=";
+    hash = "sha256-LKpd6O9suAc2+FFgpuyTClEgL/JiZiokH3DV8P3C7Aw=";
   };
 
+  # The repository already contains the generated rules.  Building would only
+  # re-generate them.
+  dontBuild = true;
+  # The check target only checks the Python code that is not used by this
+  # package, not the actual rules.
+  doCheck = false;
+
   installPhase = ''
     install -D 41-nitrokey.rules -t $out/etc/udev/rules.d
   '';
