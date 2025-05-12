From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trurl: 0.16 -> 0.16.1
Date: Mon, 12 May 2025 08:32:30 +0000
Message-ID: <406394.patch.823938b49c68@nixpkgs.nixlore.dev>
In-Reply-To: <406394@nixpkgs.nixlore.dev>
References: <406394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406394/commits/823938b49c68546a2e454918cc275c2c58ecca8b
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/curl/trurl/releases/tag/trurl-0.16.1

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/tr/trurl/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index b595363e3c83..454a63024667 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -4,21 +4,26 @@
   fetchFromGitHub,
   curl,
   python3,
+  perl,
   trurl,
   testers,
 }:
 
 stdenv.mkDerivation rec {
   pname = "trurl";
-  version = "0.16";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = "trurl";
     rev = "trurl-${version}";
-    hash = "sha256-Og7+FVCBWohVd58GVxFN3KChcG0Kts1MokiOQXZ1OTc=";
+    hash = "sha256-VCMT4WgZ6LG7yiKaRy7KTgTkbACVXb4rw62lWnVAuP0=";
   };
 
+  postPatch = ''
+    patchShebangs scripts/*
+  '';
+
   outputs = [
     "out"
     "dev"
@@ -28,10 +33,15 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ curl ];
+  nativeBuildInputs = [
+    curl
+    perl
+  ];
   buildInputs = [ curl ];
   makeFlags = [ "PREFIX=$(out)" ];
 
+  strictDeps = true;
+
   doCheck = true;
   nativeCheckInputs = [ python3 ];
   checkTarget = "test";
