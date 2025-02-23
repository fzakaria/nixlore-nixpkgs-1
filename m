From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simp_le: unpin acme
Date: Sun, 23 Feb 2025 03:48:38 +0000
Message-ID: <384424.patch.1b02f51a8713@nixpkgs.nixlore.dev>
In-Reply-To: <384424@nixpkgs.nixlore.dev>
References: <384424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384424/commits/1b02f51a8713783f08db7a84c2a50aaa8770114b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simp_le/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/simp_le/package.nix b/pkgs/by-name/si/simp_le/package.nix
index 9b6cd8fe5c9c..662e5fa25b78 100644
--- a/pkgs/by-name/si/simp_le/package.nix
+++ b/pkgs/by-name/si/simp_le/package.nix
@@ -22,6 +22,10 @@ python3Packages.buildPythonApplication rec {
       --replace "/bin/sh" "${bash}/bin/sh"
   '';
 
+  pythonRelaxDeps = [
+    "acme"
+  ];
+
   # both setuptools-scm and mock are runtime dependencies
   dependencies = with python3Packages; [
     acme
