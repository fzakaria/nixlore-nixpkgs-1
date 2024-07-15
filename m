From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jadx: fix finalAttrs.pname misuse
Date: Mon, 15 Jul 2024 14:24:38 +0000
Message-ID: <327384.patch.61cc26eef6f3@nixpkgs.nixlore.dev>
In-Reply-To: <327384@nixpkgs.nixlore.dev>
References: <327384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327384/commits/61cc26eef6f3b2b2ede2451d1074a61c1c70899a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jadx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/jadx/default.nix b/pkgs/tools/security/jadx/default.nix
index a857ed571416..a0c494fa3c63 100644
--- a/pkgs/tools/security/jadx/default.nix
+++ b/pkgs/tools/security/jadx/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "skylot";
-    repo = finalAttrs.pname;
+    repo = "jadx";
     rev = "v${finalAttrs.version}";
     hash = "sha256-3t2e3WfH/ohkdGWlfV3t9oHJ1Q6YM6nSLOgmzgJEkls=";
   };
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   mitmCache = gradle.fetchDeps {
-    inherit (finalAttrs) pname;
+    pname = "jadx";
     data = ./deps.json;
   };
 
