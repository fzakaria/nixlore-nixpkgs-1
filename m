From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixpkgs-review: correct versionCheckHook use
Date: Fri, 13 Jun 2025 16:57:54 +0000
Message-ID: <416490.patch.cc22cd59a42d@nixpkgs.nixlore.dev>
In-Reply-To: <416490@nixpkgs.nixlore.dev>
References: <416490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416490/commits/cc22cd59a42d76f622a826a6e88ffd7d1c18c86d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 504e6ffdc4234cf1393e1182958fbbb355cae1b5)
---
 pkgs/by-name/ni/nixpkgs-review/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index 5b20425a25e1..155251f82dc0 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -70,7 +70,8 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
-  nativeCheckInputs = [
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
     versionCheckHook
   ];
   versionCheckProgramArg = [ "--version" ];
