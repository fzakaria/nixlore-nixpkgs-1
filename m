From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] Literate: rename to literate
Date: Wed, 12 Jun 2024 04:43:03 +0000
Message-ID: <319219.patch.9af88ac6bee2@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/9af88ac6bee290b511c7f29e80c90d77fb02495e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/literate/dub-lock.json        |  3 ++
 pkgs/by-name/li/literate/package.nix          | 40 +++++++++++++++++++
 .../literate-programming/Literate/default.nix | 40 -------------------
 .../Literate/dub-lock.json                    |  3 --
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 6 files changed, 44 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/li/literate/dub-lock.json
 create mode 100644 pkgs/by-name/li/literate/package.nix
 delete mode 100644 pkgs/development/tools/literate-programming/Literate/default.nix
 delete mode 100644 pkgs/development/tools/literate-programming/Literate/dub-lock.json

diff --git a/pkgs/by-name/li/literate/dub-lock.json b/pkgs/by-name/li/literate/dub-lock.json
new file mode 100644
index 000000000000..18a1e415e562
--- /dev/null
+++ b/pkgs/by-name/li/literate/dub-lock.json
@@ -0,0 +1,3 @@
+{
+  "dependencies": {}
+}
diff --git a/pkgs/by-name/li/literate/package.nix b/pkgs/by-name/li/literate/package.nix
new file mode 100644
index 000000000000..29b177ec53a8
--- /dev/null
+++ b/pkgs/by-name/li/literate/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildDubPackage,
+  fetchFromGitHub,
+}:
+
+buildDubPackage {
+  pname = "literate";
+  version = "unstable-2021-01-22";
+
+  src = fetchFromGitHub {
+    owner = "zyedidia";
+    repo = "Literate";
+    rev = "7004dffec0cff3068828514eca72172274fd3f7d";
+    hash = "sha256-erNFe0+FlrslEENyO/YxYQbmec0voK31UWr5qVt+nXQ=";
+    fetchSubmodules = true;
+  };
+
+  # as there aren't any non-local dub dependencies, this file just has any empty list
+  dubLock = ./dub-lock.json;
+
+  # generate the actual .d source files defined in .lit files
+  preBuild = ''
+    make d-files
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/lit -t $out/bin
+    runHook preInstall
+  '';
+
+  meta = {
+    description = "Literate programming tool for any language";
+    homepage = "https://zyedidia.github.io/literate/";
+    license = lib.licenses.mit;
+    mainProgram = "lit";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
deleted file mode 100644
index 0892d9f64485..000000000000
--- a/pkgs/development/tools/literate-programming/Literate/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildDubPackage,
-  fetchFromGitHub,
-}:
-
-buildDubPackage {
-  pname = "Literate";
-  version = "unstable-2021-01-22";
-
-  src = fetchFromGitHub {
-    owner = "zyedidia";
-    repo = "Literate";
-    rev = "7004dffec0cff3068828514eca72172274fd3f7d";
-    hash = "sha256-erNFe0+FlrslEENyO/YxYQbmec0voK31UWr5qVt+nXQ=";
-    fetchSubmodules = true;
-  };
-
-  # as there aren't any non-local dub dependencies, this file just has any empty list
-  dubLock = ./dub-lock.json;
-
-  # generate the actual .d source files defined in .lit files
-  preBuild = ''
-    make d-files
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 bin/lit -t $out/bin
-    runHook preInstall
-  '';
-
-  meta = {
-    description = "Literate programming tool for any language";
-    homepage = "https://zyedidia.github.io/literate/";
-    license = lib.licenses.mit;
-    mainProgram = "lit";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/literate-programming/Literate/dub-lock.json b/pkgs/development/tools/literate-programming/Literate/dub-lock.json
deleted file mode 100644
index 18a1e415e562..000000000000
--- a/pkgs/development/tools/literate-programming/Literate/dub-lock.json
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-  "dependencies": {}
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af6d9fffc113..3b67651c2b73 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -702,6 +702,7 @@ mapAliases ({
   lispPackages_new = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackagesFor = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
+  Literate = literate; # Added 2024-06-12
   llama = walk; # Added 2023-01-23
 
   # Linux kernels
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e542916e5f..aafa6a3bdb54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18617,8 +18617,6 @@ with pkgs;
 
   license-scanner = callPackage ../development/tools/license-scanner { };
 
-  Literate = callPackage ../development/tools/literate-programming/Literate { };
-
   md-tangle = callPackage ../development/tools/literate-programming/md-tangle { };
 
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
