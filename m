From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotbot: 1.20.4 -> 1.21.0
Date: Mon, 21 Apr 2025 20:10:01 +0000
Message-ID: <400617.patch.9148419881e9@nixpkgs.nixlore.dev>
In-Reply-To: <400617@nixpkgs.nixlore.dev>
References: <400617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400617/commits/9148419881e97f001a9e9d1b1639b32cb39f6ea4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anishathalye/dotbot/compare/refs/tags/v1.20.4...refs/tags/v1.21.0

Changelog: https://github.com/anishathalye/dotbot/blob/v1.21.0/CHANGELOG.md
---
 pkgs/by-name/do/dotbot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dotbot/package.nix b/pkgs/by-name/do/dotbot/package.nix
index 7bb4b99872d5..0cd926383768 100644
--- a/pkgs/by-name/do/dotbot/package.nix
+++ b/pkgs/by-name/do/dotbot/package.nix
@@ -6,23 +6,23 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dotbot";
-  version = "1.20.4";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anishathalye";
     repo = "dotbot";
     tag = "v${version}";
-    hash = "sha256-GnzN8z7LP9rVD0DnKkPxJ0BxiO1YDY7MyMWBt1CAh6g=";
+    hash = "sha256-f+ykGXcQ1hLptGElQ5ZTt8z0SXnlTbdcf922AVF78bU=";
   };
 
   preCheck = ''
     patchShebangs bin/dotbot
   '';
 
-  nativeBuildInputs = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ hatchling ];
 
-  propagatedBuildInputs = with python3Packages; [ pyyaml ];
+  dependencies = with python3Packages; [ pyyaml ];
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
