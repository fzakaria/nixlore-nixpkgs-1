From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fprintd-tod: fix build
Date: Wed, 25 Sep 2024 08:12:26 +0000
Message-ID: <344384.patch.6e3333cf802f@nixpkgs.nixlore.dev>
In-Reply-To: <344384@nixpkgs.nixlore.dev>
References: <344384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344384/commits/6e3333cf802f66442b2c91aefab92878ab4be2ef
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fprintd-tod/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/fp/fprintd-tod/package.nix b/pkgs/by-name/fp/fprintd-tod/package.nix
index 3f8d369efa09..bb34e1b88de2 100644
--- a/pkgs/by-name/fp/fprintd-tod/package.nix
+++ b/pkgs/by-name/fp/fprintd-tod/package.nix
@@ -2,8 +2,13 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
+  libxml2,
   fprintd,
   libfprint-tod,
+  python3Packages,
+  libpam-wrapper,
+  gusb,
+  gobject-introspection,
 }:
 
 (fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (
@@ -19,6 +24,19 @@
       sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
     };
 
+    nativeBuildInputs = previousAttrs.nativeBuildInputs or [ ] ++ [
+      libpam-wrapper
+      python3Packages.python
+      python3Packages.pycairo
+      python3Packages.dbus-python
+      python3Packages.python-dbusmock
+      python3Packages.pygobject3
+      gusb
+      python3Packages.pypamtest
+      gobject-introspection
+      libxml2 # for xmllint
+    ];
+
     patches = previousAttrs.patches or [ ] ++ [
       (fetchpatch {
         name = "use-more-idiomatic-correct-embedded-shell-scripting";
