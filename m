From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] onedrive: fixup version test
Date: Mon, 26 Aug 2024 00:37:25 +0000
Message-ID: <337370.patch.dadebd9140eb@nixpkgs.nixlore.dev>
In-Reply-To: <337370@nixpkgs.nixlore.dev>
References: <337370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337370/commits/dadebd9140ebad4b291629845c40ae5b46eae14b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the test uses `grep --word-regexp --fixed-string`, we should use the full
version style.
---
 pkgs/by-name/on/onedrive/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 78c7ffef9c5d..db108ec5057c 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
     };
   };
 
