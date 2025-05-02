From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] gnomeExtensions/update: Fix Incompatible types in assignment error
Date: Fri, 02 May 2025 10:01:34 +0000
Message-ID: <403591.patch.c235d07e29d7@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591/commits/c235d07e29d7d074712c3e235be65e67a521e9b9
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type checking with mypy would complain:

    error: Incompatible types in assignment (expression has type "str", variable has type "dict[str, Any]")  [assignment]
---
 pkgs/desktops/gnome/extensions/update-extensions.py | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 71be9ef10713..9ad61e358f42 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -315,23 +315,23 @@ if __name__ == "__main__":
             else:
                 out.write(", ")
             # Dump each extension into a single-line string forst
-            extension = json.dumps(extension, ensure_ascii=False)
+            serialized_extension = json.dumps(extension, ensure_ascii=False)
             # Inject line breaks for each supported version
             for version in supported_versions:
                 # This one only matches the first entry
-                extension = extension.replace(
+                serialized_extension = serialized_extension.replace(
                     f'{{"{version}": {{',
                     f'{{\n    "{version}": {{',
                 )
                 # All other entries
-                extension = extension.replace(
+                serialized_extension = serialized_extension.replace(
                     f', "{version}": {{',
                     f',\n    "{version}": {{',
                 )
             # One last line break around the closing braces
-            extension = extension.replace("}}}", "}\n  }}")
+            serialized_extension = serialized_extension.replace("}}}", "}\n  }}")
 
-            out.write(extension)
+            out.write(serialized_extension)
             out.write("\n")
         out.write("]\n")
 
