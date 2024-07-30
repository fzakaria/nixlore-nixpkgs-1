From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: disable another broken test
Date: Tue, 30 Jul 2024 01:24:53 +0000
Message-ID: <330982.patch.7cebda4ea8ad@nixpkgs.nixlore.dev>
In-Reply-To: <330982@nixpkgs.nixlore.dev>
References: <330982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330982/commits/7cebda4ea8ada698cbf5c7ad1384d0c498f8ccd7
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eae9c20350ad5b133bdfd63d27a2029a5734a79)
---
 pkgs/tools/misc/diffoscope/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 7bf5b4586e0d..77425cda19ba 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -266,6 +266,8 @@ python.pkgs.buildPythonApplication rec {
 
     # Fails because it fails to determine llvm version
     "test_item3_deflate_llvm_bitcode"
+    # Fails ever since an update to imagemagick
+    "test_has_visuals"
   ] ++ lib.optionals stdenv.isDarwin [
     # Disable flaky tests on Darwin
     "test_non_unicode_filename"
