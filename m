From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] castxml: use `testers.testVersion` in `passthru.tests`
Date: Sat, 08 Jun 2024 21:26:27 +0000
Message-ID: <318368.patch.c05dd69d8bfa@nixpkgs.nixlore.dev>
In-Reply-To: <318368@nixpkgs.nixlore.dev>
References: <318368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318368/commits/c05dd69d8bfa6af5bb7396d225c25e58439456fb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(in order to prevent CLI regressions such as https://github.com/NixOS/nixpkgs/pull/318055)

(cherry picked from commit 068d1888e7d02d1e237bbd1ca94564fecb4637f8)
---
 pkgs/by-name/ca/castxml/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index 1c254f805d79..35ba5dbac31a 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -7,6 +7,7 @@
   llvmPackages,
   python3,
   stdenv,
+  testers,
   zlib,
   # Boolean flags
   withHTML ? true,
@@ -66,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru.tests = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://github.com/CastXML/CastXML";
     description = "C-family Abstract Syntax Tree XML Output";
