From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] dovecot_pigeonhole: patch regarding permission error
Date: Sun, 25 May 2025 20:12:35 +0000
Message-ID: <410912.patch.0f3e6037500c@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/0f3e6037500c5ccb70e2640429a6b5567447e0f7
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes a permission issue that occurs when saving compiled
sieve scripts sourced from the nix store. Instead of reusing the
read-only permission bits from the nix store, it explicitly uses `0700`
for the directory in which compiled sieve scripts should be saved.

Additional context:
- https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
- https://github.com/dovecot/pigeonhole/pull/15
---
 pkgs/by-name/do/dovecot/generic.nix            | 2 ++
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 1 +
 pkgs/by-name/do/dovecot_pigeonhole/package.nix | 7 +++++++
 3 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index f635109d5008..85b62b995654 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -48,6 +48,7 @@
   patches ? [ ],
   # Re-exported plugins for this version
   dovecot_pigeonhole,
+  dovecot_exporter,
 }:
 stdenv.mkDerivation {
   pname = "dovecot";
@@ -214,5 +215,6 @@ stdenv.mkDerivation {
     };
 
     pigeonhole = dovecot_pigeonhole;
+    exporter = dovecot_exporter;
   };
 }
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index f77bf581bcbb..e9817a637d15 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -9,6 +9,7 @@
   url,
   version,
   hash,
+  patches ? [ ],
   dovecot,
 }:
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
index 8e2c6236a36d..b7da71d7ad3c 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/package.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -1,12 +1,19 @@
 {
   lib,
   callPackage,
+  fetchpatch,
   dovecot,
 }:
 callPackage ./generic.nix { } rec {
   url = "https://pigeonhole.dovecot.org/releases/${lib.versions.majorMinor dovecot.version}/dovecot-pigeonhole-${version}.tar.gz";
   version = "2.4.2";
   hash = "sha256-wvkM8qAVT5SELODYyvyB8oLQ+Y38O1HDt8I4XFMxb5c=";
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/dovecot/pigeonhole/pull/15.patch";
+      sha256 = "sha256-BLBz9ZhOGEIIitnXG0uM6bZBRNnQBy4K2IJlh1+Un50=";
+    })
+  ];
 
   inherit dovecot;
 }
