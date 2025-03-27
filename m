From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krdc: temporarily disable rdp support
Date: Thu, 27 Mar 2025 11:27:55 +0000
Message-ID: <393690.patch.42d70d393c41@nixpkgs.nixlore.dev>
In-Reply-To: <393690@nixpkgs.nixlore.dev>
References: <393690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393690/commits/42d70d393c4122c857a5eadad5cc773f869b4f5b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/krdc/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/kde/gear/krdc/default.nix b/pkgs/kde/gear/krdc/default.nix
index 301b214f280d..ca6864e87903 100644
--- a/pkgs/kde/gear/krdc/default.nix
+++ b/pkgs/kde/gear/krdc/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   pkg-config,
   shared-mime-info,
@@ -10,6 +11,13 @@
 mkKdeDerivation {
   pname = "krdc";
 
+  # freerdp3 is not yet supported by 24.12 version of krdc
+  # can be dropped with 25.04 kdePackages release, as that will default to freerdp3
+  # backporting freerdp3 support is non-trivial
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_RDP" false)
+  ];
+
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
