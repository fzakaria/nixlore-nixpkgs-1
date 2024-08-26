From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Mon, 26 Aug 2024 20:01:23 +0000
Message-ID: <337542.patch.99ebda423fc8@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542/commits/99ebda423fc8b79f2310298efcc79a1d1000ba7f
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/prettytable/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
index 53143aa47fbf..d02b964f1f44 100644
--- a/pkgs/development/python-modules/prettytable/default.nix
+++ b/pkgs/development/python-modules/prettytable/default.nix
@@ -12,19 +12,17 @@
 
 buildPythonPackage rec {
   pname = "prettytable";
-  version = "3.10.1";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
+  version = "3.10.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "prettytable";
     rev = "refs/tags/${version}";
-    hash = "sha256-S23nUCA2WTxnCKKKFrtN9HYjP0SHUBPPsVNAc4SYlVg=";
+    hash = "sha256-AxbrGJmNOvDXQaTS2PnefNtJVPo/QdXm1Pf94PG9Jdw=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
