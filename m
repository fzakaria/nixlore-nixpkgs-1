From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typeinc: 1.0.1 -> 1.0.3
Date: Sat, 28 Jun 2025 06:42:34 +0000
Message-ID: <420706.patch.388426df26b8@nixpkgs.nixlore.dev>
In-Reply-To: <420706@nixpkgs.nixlore.dev>
References: <420706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420706/commits/388426df26b8e2c21c9bddf302c19cdbd2e4f17d
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typeinc/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
index a38ab3d9adf6..58635da69898 100644
--- a/pkgs/by-name/ty/typeinc/package.nix
+++ b/pkgs/by-name/ty/typeinc/package.nix
@@ -8,27 +8,21 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "typeinc";
-  version = "1.0.1";
+  version = "1.0.3";
+
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnirudhG07";
     repo = "Typeinc";
     tag = "v${version}";
-    hash = "sha256-p549vz4PoZgFybu/X/6BZfEnQAeQEA1jZAgqB5nD5UM=";
+    hash = "sha256-/R3mNxZE4Pt4UlCljsQphHBCoA2JIZrTorqU4Adcdp0=";
   };
 
-  pyproject = true;
   build-system = [ python3Packages.hatchling ];
 
   nativeBuildInputs = [ installShellFiles ];
 
-  dependencies = with python3Packages; [
-    setuptools
-    pyttsx3
-    pyperclip
-    keyboard
-  ];
-
   postInstall = ''
     installManPage docs/man/typeinc.1
   '';
