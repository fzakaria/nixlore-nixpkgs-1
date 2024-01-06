From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.pypdf: add patch for CVE-2023-46250
Date: Sat, 06 Jan 2024 08:48:52 +0000
Message-ID: <279115.patch.86a67a6d56f5@nixpkgs.nixlore.dev>
In-Reply-To: <279115@nixpkgs.nixlore.dev>
References: <279115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279115/commits/86a67a6d56f5b37a59e6647b6e927d2ccf119fca
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index df58a17aee20..d481265f1094 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , pythonOlder
 
 # build-system
@@ -37,6 +38,14 @@ buildPythonPackage rec {
     hash = "sha256-vE5ujknMpufBuwWqtjkLegTRe4eDAvBVPCVM6It2pHQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-46250.patch";
+      url = "https://github.com/py-pdf/pypdf/commit/9b23ac3c9619492570011d551d521690de9a3e2d.patch";
+      hash = "sha256-A6UEJzDAcDBoMirfow7oXLFAaDG/j4QXEHGbHBgoZA4=";
+    })
+  ];
+
   outputs = [
     "out"
     "doc"
