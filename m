From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cifs-utils: add optional dependencies
Date: Wed, 30 Oct 2024 15:56:28 +0000
Message-ID: <352406.patch.f4fdf302a7f8@nixpkgs.nixlore.dev>
In-Reply-To: <352406@nixpkgs.nixlore.dev>
References: <352406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352406/commits/f4fdf302a7f85f2e5b7d7a54efe72d95fec09ae6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for cifs.idmap, getcifsacl and setcifsacl and capability dropping in mount.cifs
---
 pkgs/os-specific/linux/cifs-utils/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/cifs-utils/default.nix b/pkgs/os-specific/linux/cifs-utils/default.nix
index 9c905b7cca6b..e05e31e9c2d7 100644
--- a/pkgs/os-specific/linux/cifs-utils/default.nix
+++ b/pkgs/os-specific/linux/cifs-utils/default.nix
@@ -5,9 +5,11 @@
   autoreconfHook,
   docutils,
   pkg-config,
+  libcap,
   libkrb5,
   keyutils,
   pam,
+  samba,
   talloc,
   python3,
 }:
@@ -29,9 +31,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     keyutils
+    libcap
     libkrb5
     pam
     python3
+    samba
     talloc
   ];
 
