From: "Benjamin Staffin" <benley@zoiks.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] _389-ds-base: add fix-32bit patch
Date: Sun, 23 Jun 2024 14:39:23 +0000
Message-ID: <321977.patch.0617728eca69@nixpkgs.nixlore.dev>
In-Reply-To: <321977@nixpkgs.nixlore.dev>
References: <321977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321977/commits/0617728eca6907fe44eacdf63c710c4a214f16ed
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <github@humanleg.org.uk>
(cherry picked from commit ac7eb3979d8d87b0787734056adae70ca4407076)
---
 pkgs/servers/ldap/389/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index fc70ace48a36..d3c1643ebb83 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -31,6 +31,7 @@
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 , zlib
 , rsync
+, fetchpatch
 , withCockpit ? true
 , withAsan ? false
 }:
@@ -46,6 +47,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-12JCd2R00L0T5EPUNO/Aw2HRID+z2krNQ09RSX9Qkj8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-32bit.patch";
+      url = "https://github.com/389ds/389-ds-base/commit/1fe029c495cc9f069c989cfbb09d449a078c56e2.patch";
+      hash = "sha256-b0HSaDjuEUKERIXKg8np+lZDdZNmrCTAXybJzF+0hq0=";
+    })
+  ];
+
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     sourceRoot = "${src.name}/src";
