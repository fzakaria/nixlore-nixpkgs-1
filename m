From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added assertions to enforce mutually exclusive options for R and Python support
Date: Tue, 07 Nov 2023 03:16:57 +0000
Message-ID: <265989.patch.7cddda227d30@nixpkgs.nixlore.dev>
In-Reply-To: <265989@nixpkgs.nixlore.dev>
References: <265989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265989/commits/7cddda227d300d850b2f3c3fa80abca3c3fcc738
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/catboost/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
index 759c7290ba45..3d86bb056eeb 100644
--- a/pkgs/development/libraries/catboost/default.nix
+++ b/pkgs/development/libraries/catboost/default.nix
@@ -19,6 +19,9 @@
 , rLibrary ? false
 }:
 
+assert rLibrary -> !pythonSupport;
+assert pythonSupport -> !rLibrary;
+
 stdenv.mkDerivation (finalAttrs: rec {
   pnameBase = "catboost";
   pname = lib.optionalString rLibrary "r-" + finalAttrs.pnameBase;
