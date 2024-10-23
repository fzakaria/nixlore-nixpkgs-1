From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libarchive-c: apply patch fixing a test with recent `libarchive` versions
Date: Wed, 23 Oct 2024 14:16:30 +0000
Message-ID: <350723.patch.f88339aeefeb@nixpkgs.nixlore.dev>
In-Reply-To: <350723@nixpkgs.nixlore.dev>
References: <350723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350723/commits/f88339aeefeb01946b090b56bec1e26d30d4d20b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd0359397108fa4e5cce3053f7609de0204f4aa7)
---
 pkgs/development/python-modules/libarchive-c/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 5338d892df34..6859fa08574f 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   libarchive,
   glibcLocales,
   mock,
@@ -21,6 +22,14 @@ buildPythonPackage rec {
     sha256 = "sha256-CO9llPIbVTuE74AeohrMAu5ICkuT/MorRlYEEFne6Uk=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-tests-with-recent-libarchive.patch";
+      url = "https://github.com/Changaco/python-libarchive-c/commit/a56e9402c76c2fb9631651de7bae07b5fbb0b624.patch";
+      hash = "sha256-OLwJQurEFAmwZJbQfhkibrR7Rcnc9vpWwBuhKxgmT7g=";
+    })
+  ];
+
   LC_ALL = "en_US.UTF-8";
 
   postPatch = ''
