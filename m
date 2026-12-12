From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eclair: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:01 +0000
Message-ID: <601276.patch.a7a440e6b9ac@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/a7a440e6b9acc4129b5fda22b788f2e6272436ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eclair/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ec/eclair/package.nix b/pkgs/by-name/ec/eclair/package.nix
index 3aeb3da847d2..2eadc21ff5fa 100644
--- a/pkgs/by-name/ec/eclair/package.nix
+++ b/pkgs/by-name/ec/eclair/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jq,
   openjdk21,
 }:
@@ -16,6 +17,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-4S2xAEGc1/9cs2n/fE4weIB7+oCqzH500QyTOaZew7A=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of eclair-cli and eclair-node
+  buildInputs = [ bashNonInteractive ];
+
   propagatedBuildInputs = [
     jq
     openjdk21
