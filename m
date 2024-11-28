From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pywal16: add man page
Date: Thu, 28 Nov 2024 06:18:49 +0000
Message-ID: <359741.patch.3a78dd097dd7@nixpkgs.nixlore.dev>
In-Reply-To: <359741@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741/commits/3a78dd097dd7057624dc492ce3f5064c6d988cc5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywal16/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index 37fe05ee5df1..211a9229fb34 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -3,6 +3,7 @@
   python3,
   fetchFromGitHub,
   imagemagick,
+  installShellFiles,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -19,11 +20,17 @@ python3.pkgs.buildPythonApplication rec {
 
   build-system = [ python3.pkgs.setuptools ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
     imagemagick
   ];
 
+  postInstall = ''
+    installManPage data/man/man1/wal.1
+  '';
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
