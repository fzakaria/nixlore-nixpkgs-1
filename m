From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlkit: set dontCheckForBrokenSymlinks
Date: Tue, 25 Feb 2025 20:20:08 +0000
Message-ID: <385089.patch.f90fbe9ee4cd@nixpkgs.nixlore.dev>
In-Reply-To: <385089@nixpkgs.nixlore.dev>
References: <385089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385089/commits/f90fbe9ee4cd03bb81a8d0094d0febda26c5ddcb
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlkit/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
index 64f69b7f4216..2239d4c1d0a1 100644
--- a/pkgs/by-name/ml/mlkit/package.nix
+++ b/pkgs/by-name/ml/mlkit/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # MLKit intentionally has some of these in its test suite.
+  # Since the test suite is available in `$out/share/mlkit/test`, we must disable this check.
+  dontCheckForBrokenSymlinks = true;
+
   checkPhase = ''
     runHook preCheck
     echo ==== Running MLKit test suite: test ====
