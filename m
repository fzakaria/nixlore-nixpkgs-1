From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.engrampa: apply patch for CVE-2023-52138
Date: Wed, 01 May 2024 10:08:45 +0000
Message-ID: <308229.patch.217af17eb106@nixpkgs.nixlore.dev>
In-Reply-To: <308229@nixpkgs.nixlore.dev>
References: <308229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308229/commits/217af17eb106cc6bec6e0fb9154f059ea86a6015
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/engrampa/security/advisories/GHSA-c98h-v39w-3r7v
---
 pkgs/desktops/mate/engrampa/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/mate/engrampa/default.nix b/pkgs/desktops/mate/engrampa/default.nix
index bdac030ed341..debd0d2a1add 100644
--- a/pkgs/desktops/mate/engrampa/default.nix
+++ b/pkgs/desktops/mate/engrampa/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , gettext
 , itstool
@@ -23,6 +24,15 @@ stdenv.mkDerivation rec {
     sha256 = "8CJBB6ek6epjCcnniqX6rIAsTPcqSawoOqnnrh6KbEo=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/mate-desktop/engrampa/security/advisories/GHSA-c98h-v39w-3r7v
+      name = "CVE-2023-52138.patch";
+      url = "https://github.com/mate-desktop/engrampa/commit/63d5dfa9005c6b16d0f0ccd888cc859fca78f970.patch";
+      hash = "sha256-0N5JifaT/uX3KJd11CDLxl/woBNVpFoaz8xYQsacH+8=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
