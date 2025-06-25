From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvchecker: adopt, set passthru.updateScript
Date: Wed, 25 Jun 2025 19:05:26 +0000
Message-ID: <420008.patch.34ae1e56c130@nixpkgs.nixlore.dev>
In-Reply-To: <420008@nixpkgs.nixlore.dev>
References: <420008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420008/commits/34ae1e56c1305b84309ea6b750db7af6af62862c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvchecker/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 16473d9a02fc..7356b900ff19 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   docutils,
   fetchFromGitHub,
+  nix-update-script,
   flaky,
   installShellFiles,
   pycurl,
@@ -77,11 +78,13 @@ buildPythonPackage rec {
     htmlparser = [ lxml ];
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "New version checker for software";
     homepage = "https://github.com/lilydjwg/nvchecker";
     changelog = "https://github.com/lilydjwg/nvchecker/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mdaniels5757 ];
   };
 }
