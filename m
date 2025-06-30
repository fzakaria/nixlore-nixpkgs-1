From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kb: 0.1.7 -> 0.1.8
Date: Mon, 30 Jun 2025 19:42:31 +0000
Message-ID: <421329.patch.970b0761195b@nixpkgs.nixlore.dev>
In-Reply-To: <421329@nixpkgs.nixlore.dev>
References: <421329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421329/commits/970b0761195b684457e82f4bec5a7917666bbeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kb/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kb/kb/package.nix b/pkgs/by-name/kb/kb/package.nix
index c5689c5c536a..14ac09ee8650 100644
--- a/pkgs/by-name/kb/kb/package.nix
+++ b/pkgs/by-name/kb/kb/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "kb";
-  version = "0.1.7";
-  format = "pyproject";
+  version = "0.1.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gnebbia";
     repo = "kb";
-    rev = "v${version}";
-    hash = "sha256-K8EAqZbl2e0h03fFwaKIclZTZARDQp1tRo44znxwW0I=";
+    tag = "v${version}";
+    hash = "sha256-X2yFQYH4nqI5CqPtKFHq3+V/itqTpUho9en4WEIRjQM=";
   };
 
   postPatch = ''
@@ -54,7 +54,7 @@ python3.pkgs.buildPythonApplication rec {
       (e.g., images, pdf, videos and others).
     '';
     homepage = "https://github.com/gnebbia/kb";
-    changelog = "https://github.com/gnebbia/kb/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/gnebbia/kb/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ wesleyjrz ];
     mainProgram = "kb";
