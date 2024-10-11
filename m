From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] todoman: add sphinxHook
Date: Fri, 11 Oct 2024 16:50:00 +0000
Message-ID: <347956.patch.525c38a835c1@nixpkgs.nixlore.dev>
In-Reply-To: <347956@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956/commits/525c38a835c1635a60eefcad7a720647aeaa07f6
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoman/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index f79a54245f8c..8faf54d4222d 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -4,6 +4,7 @@
   jq,
   lib,
   python3,
+  sphinxHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -20,6 +21,9 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     installShellFiles
+    sphinxHook
+    python3.pkgs.sphinx-click
+    python3.pkgs.sphinx-rtd-theme
   ];
 
   build-system = with python3.pkgs; [
