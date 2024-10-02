From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] goda: move to pkgs/by-name, format
Date: Wed, 02 Oct 2024 14:49:34 +0000
Message-ID: <345945.patch.e5ddbb1974a3@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/e5ddbb1974a398c47278bc343c173bb87ed365cf
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goda/package.nix        | 30 +++++++++++++++++++++++++
 pkgs/development/tools/goda/default.nix | 25 ---------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 30 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/go/goda/package.nix
 delete mode 100644 pkgs/development/tools/goda/default.nix

diff --git a/pkgs/by-name/go/goda/package.nix b/pkgs/by-name/go/goda/package.nix
new file mode 100644
index 000000000000..7aabe29df5db
--- /dev/null
+++ b/pkgs/by-name/go/goda/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  nix-update-script,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "goda";
+  version = "0.5.11";
+
+  src = fetchFromGitHub {
+    owner = "loov";
+    repo = "goda";
+    rev = "v${version}";
+    hash = "sha256-UeXn+JAR4TExZahwFozjbwXHF3QEcJvh5SzU/8VAmLg=";
+  };
+
+  vendorHash = "sha256-FYjlOYB0L4l6gF8hYtJroV1qMQD0ZmKWXBarjyConRs=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/loov/goda";
+    description = "Go Dependency Analysis toolkit";
+    maintainers = with maintainers; [ michaeladler ];
+    license = licenses.mit;
+    mainProgram = "goda";
+  };
+}
diff --git a/pkgs/development/tools/goda/default.nix b/pkgs/development/tools/goda/default.nix
deleted file mode 100644
index 1a26eebac21e..000000000000
--- a/pkgs/development/tools/goda/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, nix-update-script, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "goda";
-  version = "0.5.11";
-
-  src = fetchFromGitHub {
-    owner = "loov";
-    repo = "goda";
-    rev = "v${version}";
-    hash = "sha256-UeXn+JAR4TExZahwFozjbwXHF3QEcJvh5SzU/8VAmLg=";
-  };
-
-  vendorHash = "sha256-FYjlOYB0L4l6gF8hYtJroV1qMQD0ZmKWXBarjyConRs=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    homepage = "https://github.com/loov/goda";
-    description = "Go Dependency Analysis toolkit";
-    maintainers = with maintainers; [ michaeladler ];
-    license = licenses.mit;
-    mainProgram = "goda";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12aace53e661..d8c011cf974f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -642,8 +642,6 @@ with pkgs;
 
   gobble = callPackage ../tools/X11/gobble { };
 
-  goda = callPackage ../development/tools/goda { };
-
   gokrazy = callPackage ../development/misc/gokrazy { };
 
   gojq = callPackage ../development/tools/gojq { };
