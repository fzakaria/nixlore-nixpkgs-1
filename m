From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-camo: link nixos test
Date: Wed, 09 Jul 2025 04:40:02 +0000
Message-ID: <423699.patch.d0f4edd7806f@nixpkgs.nixlore.dev>
In-Reply-To: <423699@nixpkgs.nixlore.dev>
References: <423699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423699/commits/d0f4edd7806fa418fec1622051df81a283a990dd
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-camo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index e32a442178df..6ae59c258fa1 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -3,6 +3,7 @@
   buildGo124Module,
   fetchFromGitHub,
   installShellFiles,
+  nixosTests,
   scdoc,
 }:
 
@@ -43,6 +44,10 @@ buildGo124Module rec {
     rm pkg/camo/proxy_{,filter_}test.go
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) go-camo;
+  };
+
   meta = {
     description = "Camo server is a special type of image proxy that proxies non-secure images over SSL/TLS";
     homepage = "https://github.com/cactus/go-camo";
