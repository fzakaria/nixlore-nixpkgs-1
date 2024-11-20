From: "Seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libhyper: add curl build to `passthru.tests`
Date: Wed, 20 Nov 2024 12:40:39 +0000
Message-ID: <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
In-Reply-To: <357552@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552/commits/97a7d87cdeea5df1745f35f342b3309d225e8609
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhyper/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libhyper/package.nix b/pkgs/by-name/li/libhyper/package.nix
index 473e09552dc3..98ee847a4be7 100644
--- a/pkgs/by-name/li/libhyper/package.nix
+++ b/pkgs/by-name/li/libhyper/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  curl,
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
@@ -66,6 +67,8 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests.curl = curl.override { hyperSupport = true; };
   };
 
   meta = {
