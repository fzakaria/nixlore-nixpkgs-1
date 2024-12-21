From: "Qusic" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: add updateScript
Date: Sat, 21 Dec 2024 19:18:54 +0000
Message-ID: <367186.patch.cb0f1fafa83d@nixpkgs.nixlore.dev>
In-Reply-To: <367186@nixpkgs.nixlore.dev>
References: <367186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367186/commits/cb0f1fafa83dd30199cbeb6e58a7de4904b8dce2
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 84427e0be7d5..6654ee0f063d 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -10,6 +10,7 @@
   llvmPackages,
   musl,
   xorg,
+  gitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8EItfBV2n2rnXPCTYjDZlr/tdlEn8YOdIzOsj35w5gQ=";
   };
 
+  passthru.updateScript = gitUpdater { rev-prefix = "wrangler@"; };
+
   buildInputs =
     [
       llvmPackages.libcxx
