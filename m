From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.uv: patch find_uv_bin()
Date: Wed, 05 Mar 2025 02:21:57 +0000
Message-ID: <387153.patch.2fe736f2193f@nixpkgs.nixlore.dev>
In-Reply-To: <387153@nixpkgs.nixlore.dev>
References: <387153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387153/commits/2fe736f2193fac7a114344384a04c25f0087d32a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uv/default.nix b/pkgs/development/python-modules/uv/default.nix
index 529b3b782bc9..57f9bd8238df 100644
--- a/pkgs/development/python-modules/uv/default.nix
+++ b/pkgs/development/python-modules/uv/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage {
     versionCheckProgramArg
     ;
 
+  postPatch = ''
+    substituteInPlace python/uv/_find_uv.py \
+      --replace-fail '"""Return the uv binary path."""' "return '$out/bin/uv'"
+  '';
+
   nativeBuildInputs = [
     pkgs.cmake
     installShellFiles
