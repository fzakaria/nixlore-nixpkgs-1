From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kdePackages.kalzium: fix build with Qt 6.8
Date: Thu, 10 Oct 2024 15:24:12 +0000
Message-ID: <347756.patch.cb5823dcd582@nixpkgs.nixlore.dev>
In-Reply-To: <347756@nixpkgs.nixlore.dev>
References: <347756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347756/commits/cb5823dcd582cb7c686d45908b9c85fa05f30f26
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kalzium/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/gear/kalzium/default.nix b/pkgs/kde/gear/kalzium/default.nix
index 7cdcd1efec63..39327304ac3f 100644
--- a/pkgs/kde/gear/kalzium/default.nix
+++ b/pkgs/kde/gear/kalzium/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   pkg-config,
   ocaml,
   eigen,
@@ -10,6 +11,15 @@
 mkKdeDerivation {
   pname = "kalzium";
 
+  patches = [
+    # Fix build with Qt 6.8
+    # FIXME: remove in next major update
+    (fetchpatch {
+      url = "https://invent.kde.org/education/kalzium/-/commit/557d9bc96636f413430d0789cbf775915fc0dc45.patch";
+      hash = "sha256-KDCT/COqk7OTuF8pN7qrRrIPRU4PSGm+efpCDGbtZwA=";
+    })
+  ];
+
   # FIXME: look into how to make it find libfacile
   extraNativeBuildInputs = [
     pkg-config
