From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] algolia-cli: move to by-name and modernize derivation - Removed `with lib;` - Formatted via nixfmt - Removed `rec`
Date: Sun, 22 Sep 2024 09:07:24 +0000
Message-ID: <343678.patch.81e6fd81264f@nixpkgs.nixlore.dev>
In-Reply-To: <343678@nixpkgs.nixlore.dev>
References: <343678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343678/commits/81e6fd81264f8c215436fab56ec05cfbabbf9a71
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/algolia-cli/package.nix       | 47 +++++++++++++++++++
 .../development/tools/algolia-cli/default.nix | 36 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/al/algolia-cli/package.nix
 delete mode 100644 pkgs/development/tools/algolia-cli/default.nix

diff --git a/pkgs/by-name/al/algolia-cli/package.nix b/pkgs/by-name/al/algolia-cli/package.nix
new file mode 100644
index 000000000000..1f1debffbd5d
--- /dev/null
+++ b/pkgs/by-name/al/algolia-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+let
+  version = "1.6.11";
+in
+buildGoModule {
+  pname = "algolia-cli";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "algolia";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-VqY0h0Z3ocmgw0uFI4f6B5C/bTt3zoUXBlYPgOPxBo0=";
+  };
+
+  vendorHash = "sha256-cNuBTH7L2K4TgD0H9FZ9CjhE5AGXADaniGLD9Lhrtrk=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/algolia" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/algolia/cli/pkg/version.Version=${version}"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd algolia \
+      --bash <($out/bin/algolia completion bash) \
+      --fish <($out/bin/algolia completion fish) \
+      --zsh <($out/bin/algolia completion zsh)
+  '';
+
+  meta = {
+    description = "Algolia’s official CLI devtool";
+    mainProgram = "algolia";
+    homepage = "https://algolia.com/doc/tools/cli/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/algolia-cli/default.nix b/pkgs/development/tools/algolia-cli/default.nix
deleted file mode 100644
index f8572eeb1941..000000000000
--- a/pkgs/development/tools/algolia-cli/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "algolia-cli";
-  version = "1.6.11";
-
-  src = fetchFromGitHub {
-    owner = "algolia";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-VqY0h0Z3ocmgw0uFI4f6B5C/bTt3zoUXBlYPgOPxBo0=";
-  };
-
-  vendorHash = "sha256-cNuBTH7L2K4TgD0H9FZ9CjhE5AGXADaniGLD9Lhrtrk=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  subPackages = [ "cmd/algolia" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/algolia/cli/pkg/version.Version=${version}" ];
-
-  postInstall = ''
-    installShellCompletion --cmd algolia \
-      --bash <($out/bin/algolia completion bash) \
-      --fish <($out/bin/algolia completion fish) \
-      --zsh <($out/bin/algolia completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Algolia’s official CLI devtool";
-    mainProgram = "algolia";
-    homepage = "https://algolia.com/doc/tools/cli/";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..e764ca9a9931 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6217,8 +6217,6 @@ with pkgs;
 
   byzanz = callPackage ../applications/video/byzanz { };
 
-  algolia-cli = callPackage ../development/tools/algolia-cli { };
-
   anydesk = callPackage ../applications/networking/remote/anydesk { };
 
   anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
