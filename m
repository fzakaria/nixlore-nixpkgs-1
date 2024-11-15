From: "patryk-s" <patryk.sidzina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] package-assistant: init at 0.9.0
Date: Fri, 15 Nov 2024 17:35:06 +0000
Message-ID: <356232.patch.01314bcc6a80@nixpkgs.nixlore.dev>
In-Reply-To: <356232@nixpkgs.nixlore.dev>
References: <356232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356232/commits/01314bcc6a80f18a1e5be510b924272863b25b9b
X-GitHub-Login: patryk-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Assistant offers a streamlined CLI for managing various package managers
across different operating systems.
---
 maintainers/maintainer-list.nix               | 10 +++---
 pkgs/by-name/pa/package-assistant/package.nix | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/pa/package-assistant/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 975dff8dfa4c..6896baee6a3b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16746,11 +16746,6 @@
     githubId = 160646;
     name = "Patrick Jackson";
   };
-  patryk-s = {
-    github = "patryk-s";
-    githubId = 4283480;
-    name = "Patryk Sidzina";
-  };
   patryk27 = {
     email = "pwychowaniec@pm.me";
     github = "Patryk27";
@@ -16764,6 +16759,11 @@
     githubId = 3074260;
     name = "Patryk Sondej";
   };
+  patryk-s = {
+    github = "patryk-s";
+    githubId = 4283480;
+    name = "Patryk Sidzina";
+  };
   patternspandemic = {
     email = "patternspandemic@live.com";
     github = "patternspandemic";
diff --git a/pkgs/by-name/pa/package-assistant/package.nix b/pkgs/by-name/pa/package-assistant/package.nix
new file mode 100644
index 000000000000..80e5e328d225
--- /dev/null
+++ b/pkgs/by-name/pa/package-assistant/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "package-assistant";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "patryk-s";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-Pd5ONAqqBaOaxF5/SvtE9lNvweCzzbjC7fVj+IKTIoQ=";
+  };
+
+  cargoHash = "sha256-Ct8XvFIj6R8ZMG4s98rO0vfqpKln8Y3Vhhe78a0h9Bo=";
+
+  meta = {
+    description = "Manage your package managers";
+    longDescription = ''
+      Provides a consistent CLI interface for all supported package managers,
+      across multiple OSes, so you don't have to remember the specific syntax on a given system.
+    '';
+    homepage = "https://github.com/patryk-s/package-assistant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ patryk-s ];
+    mainProgram = "pa";
+  };
+}
