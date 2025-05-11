From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixpkgs-manual: enable python code block formatting with ruff
Date: Sun, 11 May 2025 19:48:47 +0000
Message-ID: <406256.patch.976fba544ac2@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256/commits/976fba544ac216c4421ce936a4821c9416cede8b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 15 +++++++++------
 doc/packages/python-tree-sitter.section.md |  2 +-
 doc/tests/check-nix-code-blocks.nix        |  2 ++
 doc/tests/mdcr-config.toml                 |  4 ++++
 4 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index e048fe939313..35cf990ede34 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -708,8 +708,9 @@ Sometimes, we have a script whose header looks like this:
 ```python
 #!/usr/bin/env python3
 import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
+
+a = np.array([1, 2])
+b = np.array([3, 4])
 print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
 
@@ -730,8 +731,9 @@ without that bit of knowledge. That can be done by using `nix-shell` as a
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p "python3.withPackages(ps: [ ps.numpy ])"
 import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
+
+a = np.array([1, 2])
+b = np.array([3, 4])
 print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
 
@@ -760,8 +762,9 @@ can make it fully reproducible by pinning the `nixpkgs` import:
 #!nix-shell -i python3 -p "python3.withPackages (ps: [ ps.numpy ])"
 #!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e51209796c4262bfb8908e3d6d72302fe4e96f5f.tar.gz
 import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
+
+a = np.array([1, 2])
+b = np.array([3, 4])
 print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
 
diff --git a/doc/packages/python-tree-sitter.section.md b/doc/packages/python-tree-sitter.section.md
index 6ccaa31a6283..5c4c2426c027 100644
--- a/doc/packages/python-tree-sitter.section.md
+++ b/doc/packages/python-tree-sitter.section.md
@@ -44,7 +44,7 @@ tree = parser.parse(
           println!("Hello, world!");
         }
         """,
-        "utf8"
+        "utf8",
     )
 )
 
diff --git a/doc/tests/check-nix-code-blocks.nix b/doc/tests/check-nix-code-blocks.nix
index 5ec934f6bba8..774cf1c005c5 100644
--- a/doc/tests/check-nix-code-blocks.nix
+++ b/doc/tests/check-nix-code-blocks.nix
@@ -2,6 +2,7 @@
   runCommand,
   markdown-code-runner,
   nixfmt-rfc-style,
+  ruff,
 }:
 
 runCommand "manual_check-nix-code-blocks"
@@ -9,6 +10,7 @@ runCommand "manual_check-nix-code-blocks"
     nativeBuildInputs = [
       markdown-code-runner
       nixfmt-rfc-style
+      ruff
     ];
   }
   ''
diff --git a/doc/tests/mdcr-config.toml b/doc/tests/mdcr-config.toml
index 489049f648f0..aac61be733f0 100644
--- a/doc/tests/mdcr-config.toml
+++ b/doc/tests/mdcr-config.toml
@@ -1,3 +1,7 @@
 [presets.nixfmt]
 language = "nix"
 command = ["nixfmt"]
+
+[presets.ruff]
+language = "python"
+command = ["ruff", "format", "-"]
