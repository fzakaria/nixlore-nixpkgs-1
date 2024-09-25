From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix: ofborg-eval check
Date: Wed, 25 Sep 2024 03:55:20 +0000
Message-ID: <344344.patch.c9c1b58e2dee@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344/commits/c9c1b58e2deeb7e45006d09e6e4c0d950d6c75a1
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dooit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index 62dffcad0cdf..f46d17b22703 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchPypi,
   dooit,
   python311,
   testers,
@@ -35,7 +36,7 @@ python3.pkgs.buildPythonApplication rec {
     pyyaml
     (python3.pkgs.textual.overrideAttrs (oldAttrs: rec {
       version = "0.47.0";
-      src = python3.pkgs.fetchPypi {
+      src = fetchPypi {
         pname = "textual";
         version = "0.47.0";
         sha256 = "sha256-YTkSBBqoc55O9yi7KYttAPK/4/5SisZLwMzAb0/2VuA=";
