From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipwright: fix build on gcc14
Date: Tue, 24 Dec 2024 19:55:19 +0000
Message-ID: <367988.patch.7a47cb5e0564@nixpkgs.nixlore.dev>
In-Reply-To: <367988@nixpkgs.nixlore.dev>
References: <367988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367988/commits/7a47cb5e0564ed8050d7591029f71ee322757880
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shipwright/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 97c32fbe7e3e..3b47b20b8929 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -6,6 +6,7 @@
   lib,
   fetchFromGitHub,
   fetchurl,
+  fetchpatch,
   copyDesktopItems,
   makeDesktopItem,
   python3,
@@ -43,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./darwin-fixes.patch
+    (fetchpatch {
+      name = "gcc14.patch";
+      url = "https://github.com/HarbourMasters/Shipwright/commit/1bc15d5bf3042d4fd64e1952eb68c47a7d5d8061.patch";
+      hash = "sha256-OpjP+rGqx56DB4W8yzLkxuxSAQa6oXQqtbQ2cNcFjYQ=";
+    })
   ];
 
   # This would get fetched at build time otherwise, see:
