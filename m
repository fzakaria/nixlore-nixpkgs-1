From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] mvfst: add update script
Date: Tue, 19 Nov 2024 15:14:10 +0000
Message-ID: <357299.patch.8c231c9ef740@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/8c231c9ef7408bee409372f09f138288c1069737
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0931562600485a700fd8d3ed65af94495e13e3c2)
---
 pkgs/by-name/mv/mvfst/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index f01f1be5a817..b551e0e7fcf8 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -17,6 +17,8 @@
   fizz,
 
   gtest,
+
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -132,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
     remove-references-to -t ${gtest.dev} $out/lib/*
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Implementation of the QUIC transport protocol";
     homepage = "https://github.com/facebook/mvfst";
