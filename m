From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labctl: 0.0.22 -> 0.0.22-unstable-2024-05-10
Date: Mon, 19 Aug 2024 12:58:15 +0000
Message-ID: <335809.patch.f3c94988cd60@nixpkgs.nixlore.dev>
In-Reply-To: <335809@nixpkgs.nixlore.dev>
References: <335809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335809/commits/f3c94988cd60d8bba9b442bbee22f269263c4802
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/la/labctl/package.nix       | 43 ++++++++++++++++++++
 pkgs/tools/networking/labctl/default.nix | 52 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 43 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/la/labctl/package.nix
 delete mode 100644 pkgs/tools/networking/labctl/default.nix

diff --git a/pkgs/by-name/la/labctl/package.nix b/pkgs/by-name/la/labctl/package.nix
new file mode 100644
index 000000000000..231d0984b207
--- /dev/null
+++ b/pkgs/by-name/la/labctl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "labctl";
+  version = "0.0.22-unstable-2024-05-10";
+
+  src = fetchFromGitHub {
+    owner = "labctl";
+    repo = "labctl";
+    rev = "1a8b11402def10819d36b9f7f44e82612ef22674";
+    hash = "sha256-px5jrfllo6teJaNrqIQVyqMwArCw625xSVM7V/xW/IA=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-Ycr/IZckIFysS9Goes58hhgh96UMRHjYWfWlQU23mXk=";
+
+  ldflags = [
+    "-X=github.com/labctl/labctl/app.version=${version}"
+    "-X=github.com/labctl/labctl/app.commit=${src.rev}"
+    "-X=github.com/labctl/labctl/app.date=1970-01-01T00:00:00Z"
+  ];
+
+  postInstall = ''
+    local INSTALL="$out/bin/labctl"
+    installShellCompletion --cmd labctl \
+      --bash <(echo "complete -C $INSTALL labctl") \
+      --zsh <(echo "complete -o nospace -C $INSTALL labctl")
+  '';
+
+  meta = with lib; {
+    description = "collection of helper tools for network engineers, while configuring and experimenting with their own network labs";
+    homepage = "https://labctl.net";
+    license = licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "labctl";
+  };
+}
diff --git a/pkgs/tools/networking/labctl/default.nix b/pkgs/tools/networking/labctl/default.nix
deleted file mode 100644
index 89c84e4f1832..000000000000
--- a/pkgs/tools/networking/labctl/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, fetchpatch
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "labctl";
-  version = "0.0.22";
-
-  src = fetchFromGitHub {
-    owner = "labctl";
-    repo = "labctl";
-    rev = "v${version}";
-    hash = "sha256-84t7qhLafNyPLgHmFQUsizEn6Us44dDTercGEm9lup4=";
-  };
-
-  patches = [
-    # Fix build failure with Go 1.21 by updating go4.org/unsafe/assume-no-moving-gc
-    # See https://github.com/labctl/labctl/pull/4
-    (fetchpatch {
-      url = "https://github.com/labctl/labctl/commit/615d05e94b991362beddce71c7ee34eae7fc93ff.patch";
-      hash = "sha256-4JrXSsg8rfuH6i8XyLd/qO6AibkRMDBIpfT8r1yS75c=";
-    })
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  vendorHash = "sha256-Ycr/IZckIFysS9Goes58hhgh96UMRHjYWfWlQU23mXk=";
-
-  ldflags = [
-    "-X=github.com/labctl/labctl/app.version=${version}"
-    "-X=github.com/labctl/labctl/app.commit=${src.rev}"
-    "-X=github.com/labctl/labctl/app.date=1970-01-01T00:00:00Z"
-  ];
-
-  postInstall = ''
-    local INSTALL="$out/bin/labctl"
-    installShellCompletion --cmd labctl \
-      --bash <(echo "complete -C $INSTALL labctl") \
-      --zsh <(echo "complete -o nospace -C $INSTALL labctl")
-  '';
-
-  meta = with lib; {
-    description = "collection of helper tools for network engineers, while configuring and experimenting with their own network labs";
-    homepage = "https://labctl.net";
-    license = licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "labctl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba3cf0100fc..6b86c8cc8234 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2459,8 +2459,6 @@ with pkgs;
 
   lab = callPackage ../applications/version-management/lab { };
 
-  labctl = callPackage ../tools/networking/labctl { };
-
   legit = callPackage ../applications/version-management/legit { };
 
   legit-web = callPackage ../applications/version-management/legit-web { };
