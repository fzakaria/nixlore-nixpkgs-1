From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python313Packages.private-gpt: fix dependencies
Date: Mon, 10 Feb 2025 14:15:55 +0000
Message-ID: <380908.patch.7ec5e385ef44@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/7ec5e385ef4473f11dc49482d006054fed7d182e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/private-gpt/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
index 827c02e36797..d814ad05ab5e 100644
--- a/pkgs/development/python-modules/private-gpt/default.nix
+++ b/pkgs/development/python-modules/private-gpt/default.nix
@@ -8,6 +8,7 @@
   poetry-core,
 
   # dependencies
+  cryptography,
   docx2txt,
   fastapi,
   injector,
@@ -16,7 +17,6 @@
   python-multipart,
   pyyaml,
   transformers,
-  uvicorn,
   watchdog,
 
   # optional-dependencies
@@ -48,9 +48,11 @@ buildPythonPackage rec {
     "llama-index-core"
     "llama-index-readers-file"
     "python-multipart"
+    "watchdog"
   ];
 
   dependencies = [
+    cryptography
     docx2txt
     fastapi
     injector
@@ -59,7 +61,6 @@ buildPythonPackage rec {
     python-multipart
     pyyaml
     transformers
-    uvicorn
     watchdog
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
