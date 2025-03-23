From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.mat2: fix test with exiftool 13.25
Date: Sun, 23 Mar 2025 22:35:55 +0000
Message-ID: <392540.patch.a008b75acaab@nixpkgs.nixlore.dev>
In-Reply-To: <392540@nixpkgs.nixlore.dev>
References: <392540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392540/commits/a008b75acaab99f9e8442137401afe1e1de64e55
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 4f781d6109c5..f998632610d5 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pytestCheckHook,
   fetchFromGitLab,
+  fetchpatch,
   replaceVars,
   bubblewrap,
   exiftool,
@@ -36,6 +37,11 @@ buildPythonPackage rec {
 
   patches =
     [
+      (fetchpatch {
+        name = "exiftool-13.25-compat.patch";
+        url = "https://0xacab.org/jvoisin/mat2/-/commit/473903b70e1b269a6110242a9c098a10c18554e2.patch";
+        hash = "sha256-vxxjAFwiTDlcTT3ZlfhOG4rlzBJS+LhLoA++8y2hEok=";
+      })
       # hardcode paths to some binaries
       (replaceVars ./paths.patch {
         exiftool = lib.getExe exiftool;
