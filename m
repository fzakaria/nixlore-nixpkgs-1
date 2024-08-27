From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra_unstable: Fix CVE-2024-45049
Date: Tue, 27 Aug 2024 18:53:45 +0000
Message-ID: <337765.patch.422d214c1422@nixpkgs.nixlore.dev>
In-Reply-To: <337765@nixpkgs.nixlore.dev>
References: <337765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337765/commits/422d214c1422814058968350afe3bda6577b3a76
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/unstable.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
index 2416ce700c89..5305c9854f9d 100644
--- a/pkgs/development/tools/misc/hydra/unstable.nix
+++ b/pkgs/development/tools/misc/hydra/unstable.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchpatch2
 , nix
 , perlPackages
 , buildEnv
@@ -132,6 +133,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NzsqjLSobba4BJ5FS3vccC9rAH0OE9XI97geGj0KHts=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/NixOS/hydra/commit/916531dc9ccee52e6dab256232933fcf6d198158.patch";
+      hash = "sha256-JOtlYr+K934UIqHvfLMd/jfRRU+Tci0kvtyhOvlwxEs=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2024-45049.patch";
+      url = "https://github.com/NixOS/hydra/commit/f73043378907c2c7e44f633ad764c8bdd1c947d5.patch";
+      hash = "sha256-IS6GCuRLW+ULDD7udpGX2tO85bV2gGOX6DLLw3NTkJU=";
+    })
+  ];
+
   buildInputs = [
     unzip
     libpqxx
