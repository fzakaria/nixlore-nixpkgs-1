From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] direnv: move to by-name
Date: Thu, 25 Jul 2024 20:39:57 +0000
Message-ID: <329997.patch.3d2cee1c04d4@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/3d2cee1c04d420572c81abe4e32c86e3dcf7e1aa
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 55 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/direnv/default.nix | 55 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/di/direnv/package.nix
 delete mode 100644 pkgs/tools/misc/direnv/default.nix

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
new file mode 100644
index 000000000000..033f73249f0b
--- /dev/null
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -0,0 +1,55 @@
+{ lib, stdenv, fetchFromGitHub, buildGoModule, bash, fish, zsh }:
+
+buildGoModule rec {
+  pname = "direnv";
+  version = "2.34.0";
+
+  src = fetchFromGitHub {
+    owner = "direnv";
+    repo = "direnv";
+    rev = "v${version}";
+    sha256 = "sha256-EvzqLS/FiWrbIXDkp0L/T8QNKnRGuQkbMWajI3X3BDw=";
+  };
+
+  vendorHash = "sha256-FfKvLPv+jUT5s2qQ7QlzBMArI+acj7nhpE8FGMPpp5E=";
+
+  # we have no bash at the moment for windows
+  BASH_PATH =
+    lib.optionalString (!stdenv.hostPlatform.isWindows)
+    "${bash}/bin/bash";
+
+  # replace the build phase to use the GNUMakefile instead
+  buildPhase = ''
+    make BASH_PATH=$BASH_PATH
+  '';
+
+  installPhase = ''
+    make install PREFIX=$out
+  '';
+
+  nativeCheckInputs = [ fish zsh ];
+
+  checkPhase = ''
+    export HOME=$(mktemp -d)
+    make test-go test-bash test-fish test-zsh
+  '';
+
+  meta = with lib; {
+    description = "Shell extension that manages your environment";
+    longDescription = ''
+      Once hooked into your shell direnv is looking for an .envrc file in your
+      current directory before every prompt.
+
+      If found it will load the exported environment variables from that bash
+      script into your current environment, and unload them if the .envrc is
+      not reachable from the current path anymore.
+
+      In short, this little tool allows you to have project-specific
+      environment variables.
+    '';
+    homepage = "https://direnv.net";
+    license = licenses.mit;
+    maintainers = [ maintainers.zimbatm ];
+    mainProgram = "direnv";
+  };
+}
diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
deleted file mode 100644
index 033f73249f0b..000000000000
--- a/pkgs/tools/misc/direnv/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, buildGoModule, bash, fish, zsh }:
-
-buildGoModule rec {
-  pname = "direnv";
-  version = "2.34.0";
-
-  src = fetchFromGitHub {
-    owner = "direnv";
-    repo = "direnv";
-    rev = "v${version}";
-    sha256 = "sha256-EvzqLS/FiWrbIXDkp0L/T8QNKnRGuQkbMWajI3X3BDw=";
-  };
-
-  vendorHash = "sha256-FfKvLPv+jUT5s2qQ7QlzBMArI+acj7nhpE8FGMPpp5E=";
-
-  # we have no bash at the moment for windows
-  BASH_PATH =
-    lib.optionalString (!stdenv.hostPlatform.isWindows)
-    "${bash}/bin/bash";
-
-  # replace the build phase to use the GNUMakefile instead
-  buildPhase = ''
-    make BASH_PATH=$BASH_PATH
-  '';
-
-  installPhase = ''
-    make install PREFIX=$out
-  '';
-
-  nativeCheckInputs = [ fish zsh ];
-
-  checkPhase = ''
-    export HOME=$(mktemp -d)
-    make test-go test-bash test-fish test-zsh
-  '';
-
-  meta = with lib; {
-    description = "Shell extension that manages your environment";
-    longDescription = ''
-      Once hooked into your shell direnv is looking for an .envrc file in your
-      current directory before every prompt.
-
-      If found it will load the exported environment variables from that bash
-      script into your current environment, and unload them if the .envrc is
-      not reachable from the current path anymore.
-
-      In short, this little tool allows you to have project-specific
-      environment variables.
-    '';
-    homepage = "https://direnv.net";
-    license = licenses.mit;
-    maintainers = [ maintainers.zimbatm ];
-    mainProgram = "direnv";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87e686496455..12e67bb2de6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4867,8 +4867,6 @@ with pkgs;
 
   dirb = callPackage ../tools/networking/dirb { };
 
-  direnv = callPackage ../tools/misc/direnv { };
-
   dirstalk = callPackage ../tools/security/dirstalk { };
 
   h = callPackage ../tools/misc/h { };
