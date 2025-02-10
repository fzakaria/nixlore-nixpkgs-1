From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lf: move to pkgs/by-name
Date: Mon, 10 Feb 2025 01:21:51 +0000
Message-ID: <380779.patch.0da935170fff@nixpkgs.nixlore.dev>
In-Reply-To: <380779@nixpkgs.nixlore.dev>
References: <380779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380779/commits/0da935170fff461a3bb3fc48b8e336618b983df8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/file-managers/lf/default.nix | 54 -------------------
 pkgs/by-name/lf/lf/package.nix                | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/lf/default.nix
 create mode 100644 pkgs/by-name/lf/lf/package.nix

diff --git a/pkgs/applications/file-managers/lf/default.nix b/pkgs/applications/file-managers/lf/default.nix
deleted file mode 100644
index 2109b49807d3..000000000000
--- a/pkgs/applications/file-managers/lf/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "lf";
-  version = "34";
-
-  src = fetchFromGitHub {
-    owner = "gokcehan";
-    repo = "lf";
-    rev = "r${version}";
-    hash = "sha256-LUlNwzTusp3Deg01K0HOtR5VXI6Ujnb1Dq6p88gFxAU=";
-  };
-
-  vendorHash = "sha256-CwsHhFVdC+OCv0LWEahJYu33fE0/isNlHKG3rtEw0Ic=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.gVersion=r${version}"
-  ];
-
-  # Force the use of the pure-go implementation of the os/user library.
-  # Relevant issue: https://github.com/gokcehan/lf/issues/191
-  tags = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "osusergo" ];
-
-  postInstall = ''
-    install -D --mode=444 lf.desktop $out/share/applications/lf.desktop
-    installManPage lf.1
-    installShellCompletion etc/lf.{bash,zsh,fish}
-  '';
-
-  meta = with lib; {
-    description = "Terminal file manager written in Go and heavily inspired by ranger";
-    longDescription = ''
-      lf (as in "list files") is a terminal file manager written in Go. It is
-      heavily inspired by ranger with some missing and extra features. Some of
-      the missing features are deliberately omitted since it is better if they
-      are handled by external tools.
-    '';
-    homepage = "https://godoc.org/github.com/gokcehan/lf";
-    changelog = "https://github.com/gokcehan/lf/releases/tag/r${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
-    mainProgram = "lf";
-  };
-}
diff --git a/pkgs/by-name/lf/lf/package.nix b/pkgs/by-name/lf/lf/package.nix
new file mode 100644
index 000000000000..2109b49807d3
--- /dev/null
+++ b/pkgs/by-name/lf/lf/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "lf";
+  version = "34";
+
+  src = fetchFromGitHub {
+    owner = "gokcehan";
+    repo = "lf";
+    rev = "r${version}";
+    hash = "sha256-LUlNwzTusp3Deg01K0HOtR5VXI6Ujnb1Dq6p88gFxAU=";
+  };
+
+  vendorHash = "sha256-CwsHhFVdC+OCv0LWEahJYu33fE0/isNlHKG3rtEw0Ic=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.gVersion=r${version}"
+  ];
+
+  # Force the use of the pure-go implementation of the os/user library.
+  # Relevant issue: https://github.com/gokcehan/lf/issues/191
+  tags = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "osusergo" ];
+
+  postInstall = ''
+    install -D --mode=444 lf.desktop $out/share/applications/lf.desktop
+    installManPage lf.1
+    installShellCompletion etc/lf.{bash,zsh,fish}
+  '';
+
+  meta = with lib; {
+    description = "Terminal file manager written in Go and heavily inspired by ranger";
+    longDescription = ''
+      lf (as in "list files") is a terminal file manager written in Go. It is
+      heavily inspired by ranger with some missing and extra features. Some of
+      the missing features are deliberately omitted since it is better if they
+      are handled by external tools.
+    '';
+    homepage = "https://godoc.org/github.com/gokcehan/lf";
+    changelog = "https://github.com/gokcehan/lf/releases/tag/r${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dotlambda ];
+    mainProgram = "lf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a58cf1edb0c..9db2ad349c09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1484,8 +1484,6 @@ with pkgs;
 
   krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
 
-  lf = callPackage ../applications/file-managers/lf { };
-
   ctpv = callPackage ../applications/file-managers/lf/ctpv.nix { };
 
   mc = callPackage ../applications/file-managers/mc {
