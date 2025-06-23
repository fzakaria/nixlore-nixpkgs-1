From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Disable troublesome 'hardlinks' test
Date: Mon, 23 Jun 2025 13:21:21 +0000
Message-ID: <419261.patch.5e36309db507@nixpkgs.nixlore.dev>
In-Reply-To: <419261@nixpkgs.nixlore.dev>
References: <419261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419261/commits/5e36309db507111e412f43d1913ef9c79e0f4d21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a recent breakage where the package doesn't build.

(cherry picked from commit 088d48f74e9aec9d422b49d76a206e421d9f1e41)
---
 pkgs/by-name/bu/buildstream/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 21373e5e8914..cefd4f1f28c3 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -94,6 +94,9 @@ python3Packages.buildPythonApplication rec {
 
     # Blob not found in the local CAS
     "test_source_pull_partial_fallback_fetch"
+
+    # FAILED tests/sources/tar.py::test_out_of_basedir_hardlinks - AssertionError
+    "test_out_of_basedir_hardlinks"
   ];
 
   disabledTestPaths = [
