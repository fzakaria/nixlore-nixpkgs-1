From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] .editorconfig: move subfolder config into separate .editorconfig files
Date: Thu, 08 May 2025 07:10:39 +0000
Message-ID: <405145.patch.f662d2cf80eb@nixpkgs.nixlore.dev>
In-Reply-To: <405145@nixpkgs.nixlore.dev>
References: <405145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405145/commits/f662d2cf80eb5208aaf959a512091c77bc49a522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids paths in the top-level file getting out-of-sync, because the
.editorconfig files would be moved together with the files they target.

(cherry picked from commit c8d2eca963370b84f8a5cbc8e11628f1f0602876)
---
 .editorconfig                                 | 43 ++-----------------
 lib/tests/.editorconfig                       |  3 ++
 .../networking/ircd-hybrid/.editorconfig      |  2 +
 .../dotnet/dotnetenv/Wrapper/.editorconfig    |  5 +++
 pkgs/by-name/ov/ovftool/.editorconfig         |  5 +++
 .../development/haskell-modules/.editorconfig |  3 ++
 pkgs/kde/generated/.editorconfig              |  3 ++
 .../documentation-highlighter/.editorconfig   |  2 +
 pkgs/servers/dict/.editorconfig               |  2 +
 pkgs/tools/misc/timidity/.editorconfig        |  2 +
 .../security/qdigidoc/vendor/.editorconfig    |  4 ++
 11 files changed, 34 insertions(+), 40 deletions(-)
 create mode 100644 lib/tests/.editorconfig
 create mode 100644 nixos/modules/services/networking/ircd-hybrid/.editorconfig
 create mode 100644 pkgs/build-support/dotnet/dotnetenv/Wrapper/.editorconfig
 create mode 100644 pkgs/by-name/ov/ovftool/.editorconfig
 create mode 100644 pkgs/development/haskell-modules/.editorconfig
 create mode 100644 pkgs/kde/generated/.editorconfig
 create mode 100644 pkgs/misc/documentation-highlighter/.editorconfig
 create mode 100644 pkgs/servers/dict/.editorconfig
 create mode 100644 pkgs/tools/misc/timidity/.editorconfig
 create mode 100644 pkgs/tools/security/qdigidoc/vendor/.editorconfig

diff --git a/.editorconfig b/.editorconfig
index 4da4be2c075a..bf3a087fa52a 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -81,47 +81,10 @@ charset = unset
 [eggs.nix]
 trim_trailing_whitespace = unset
 
-[nixos/modules/services/networking/ircd-hybrid/*.{conf,in}]
-trim_trailing_whitespace = unset
-
-[pkgs/build-support/dotnet/dotnetenv/Wrapper/**]
-end_of_line = unset
-indent_style = unset
-insert_final_newline = unset
-trim_trailing_whitespace = unset
-
 [pkgs/development/compilers/elm/registry.dat]
 end_of_line = unset
 insert_final_newline = unset
 
-[pkgs/development/haskell-modules/hackage-packages.nix]
-indent_style = unset
-trim_trailing_whitespace = unset
-
-[pkgs/misc/documentation-highlighter/**]
-insert_final_newline = unset
-
-[pkgs/servers/dict/wordnet_structures.py]
-trim_trailing_whitespace = unset
-
-[pkgs/tools/misc/timidity/timidity.cfg]
-trim_trailing_whitespace = unset
-
-[pkgs/tools/security/qdigidoc/vendor/*]
-end_of_line = unset
-insert_final_newline = unset
-trim_trailing_whitespace = unset
-
-[pkgs/by-name/ov/ovftool/*.ova]
-end_of_line = unset
-insert_final_newline = unset
-trim_trailing_whitespace = unset
-charset = unset
-
-[lib/tests/*.plist]
-indent_style = tab
-insert_final_newline = unset
-
-[pkgs/kde/generated/**]
-insert_final_newline = unset
-end_of_line = unset
+# Keep this hint at the bottom:
+# Please don't add entries for subfolders here.
+# Create <subfolder>/.editorconfig instead.
diff --git a/lib/tests/.editorconfig b/lib/tests/.editorconfig
new file mode 100644
index 000000000000..7853c13cecf3
--- /dev/null
+++ b/lib/tests/.editorconfig
@@ -0,0 +1,3 @@
+[*.plist]
+indent_style = tab
+insert_final_newline = unset
diff --git a/nixos/modules/services/networking/ircd-hybrid/.editorconfig b/nixos/modules/services/networking/ircd-hybrid/.editorconfig
new file mode 100644
index 000000000000..de54d884adbd
--- /dev/null
+++ b/nixos/modules/services/networking/ircd-hybrid/.editorconfig
@@ -0,0 +1,2 @@
+[*.{conf,in}]
+trim_trailing_whitespace = unset
diff --git a/pkgs/build-support/dotnet/dotnetenv/Wrapper/.editorconfig b/pkgs/build-support/dotnet/dotnetenv/Wrapper/.editorconfig
new file mode 100644
index 000000000000..15ffe1f4b563
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetenv/Wrapper/.editorconfig
@@ -0,0 +1,5 @@
+[*]
+end_of_line = unset
+indent_style = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
diff --git a/pkgs/by-name/ov/ovftool/.editorconfig b/pkgs/by-name/ov/ovftool/.editorconfig
new file mode 100644
index 000000000000..1eadccb7c232
--- /dev/null
+++ b/pkgs/by-name/ov/ovftool/.editorconfig
@@ -0,0 +1,5 @@
+[*.ova]
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
+charset = unset
diff --git a/pkgs/development/haskell-modules/.editorconfig b/pkgs/development/haskell-modules/.editorconfig
new file mode 100644
index 000000000000..de310be0cf85
--- /dev/null
+++ b/pkgs/development/haskell-modules/.editorconfig
@@ -0,0 +1,3 @@
+[hackage-packages.nix]
+indent_style = unset
+trim_trailing_whitespace = unset
diff --git a/pkgs/kde/generated/.editorconfig b/pkgs/kde/generated/.editorconfig
new file mode 100644
index 000000000000..f3dddf6df2e6
--- /dev/null
+++ b/pkgs/kde/generated/.editorconfig
@@ -0,0 +1,3 @@
+[*]
+insert_final_newline = unset
+end_of_line = unset
diff --git a/pkgs/misc/documentation-highlighter/.editorconfig b/pkgs/misc/documentation-highlighter/.editorconfig
new file mode 100644
index 000000000000..9ccdc724d4f3
--- /dev/null
+++ b/pkgs/misc/documentation-highlighter/.editorconfig
@@ -0,0 +1,2 @@
+[*]
+insert_final_newline = unset
diff --git a/pkgs/servers/dict/.editorconfig b/pkgs/servers/dict/.editorconfig
new file mode 100644
index 000000000000..cd4aff0e2b1a
--- /dev/null
+++ b/pkgs/servers/dict/.editorconfig
@@ -0,0 +1,2 @@
+[wordnet_structures.py]
+trim_trailing_whitespace = unset
diff --git a/pkgs/tools/misc/timidity/.editorconfig b/pkgs/tools/misc/timidity/.editorconfig
new file mode 100644
index 000000000000..000113a94410
--- /dev/null
+++ b/pkgs/tools/misc/timidity/.editorconfig
@@ -0,0 +1,2 @@
+[timidity.cfg]
+trim_trailing_whitespace = unset
diff --git a/pkgs/tools/security/qdigidoc/vendor/.editorconfig b/pkgs/tools/security/qdigidoc/vendor/.editorconfig
new file mode 100644
index 000000000000..b64983d0d5bb
--- /dev/null
+++ b/pkgs/tools/security/qdigidoc/vendor/.editorconfig
@@ -0,0 +1,4 @@
+[*]
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
