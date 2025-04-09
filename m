From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepsecrets: use `pythonRelaxDeps`
Date: Wed, 09 Apr 2025 12:23:25 +0000
Message-ID: <397354.patch.9e7746901ce5@nixpkgs.nixlore.dev>
In-Reply-To: <397354@nixpkgs.nixlore.dev>
References: <397354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397354/commits/9e7746901ce54092fd4546806a17c6b8629647ee
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/deepsecrets/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/deepsecrets/default.nix b/pkgs/tools/security/deepsecrets/default.nix
index 21e68a970a7d..6d77a683039d 100644
--- a/pkgs/tools/security/deepsecrets/default.nix
+++ b/pkgs/tools/security/deepsecrets/default.nix
@@ -16,12 +16,11 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-VfIsPgStHcIYGbfrOs1mvgoq0ZoVSZwILFVBeMt/5Jc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-warn 'pyyaml = "^5.4.1"' 'pyyaml = "*"' \
-      --replace-warn 'regex = "^2023.3.23"' 'regex = "*"' \
-      --replace-warn 'mmh3 = "^3.0.0"' 'mmh3 = "*"'
-  '';
+  pythonRelaxDeps = [
+    "pyyaml"
+    "regex"
+    "mmh3"
+  ];
 
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
