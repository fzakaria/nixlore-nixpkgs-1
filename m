From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cleanlab: fix patch
Date: Tue, 14 Jan 2025 07:15:56 +0000
Message-ID: <373654.patch.31bcc9316230@nixpkgs.nixlore.dev>
In-Reply-To: <373654@nixpkgs.nixlore.dev>
References: <373654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373654/commits/31bcc9316230c52a7690a0c74bc15335cfa326c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cleanlab/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index ad7a59d343e6..7f84c0646e69 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -44,11 +44,12 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # https://github.com/cleanlab/cleanlab/pull/1224
+    # https://github.com/cleanlab/cleanlab/pull/1224 (merged)
+    # TODO: remove this patch when updating to the next release (2.8.0)
     (fetchpatch {
       name = "numpy2-compatibility";
-      url = "https://github.com/GaetanLepage/cleanlab/commit/7d4cef11cf8d58b0ca7dba78f4c64995ed709274.patch";
-      hash = "sha256-1mLEITYj30F9tJh8tajWnpGC5FANh8he/lgw1f+LAsI=";
+      url = "https://github.com/cleanlab/cleanlab/commit/bed10f5bdf538358e760ad98a0965f9b447b45ad.patch";
+      hash = "sha256-czSK05wrLfSpJF2j+YwcDeDIKspkcCEB2hKlX5H3Gns=";
     })
   ];
 
