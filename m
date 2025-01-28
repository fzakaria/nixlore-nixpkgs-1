From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cocogitto: move to by-name
Date: Tue, 28 Jan 2025 12:11:42 +0000
Message-ID: <377542.patch.6640ae7c7e7a@nixpkgs.nixlore.dev>
In-Reply-To: <377542@nixpkgs.nixlore.dev>
References: <377542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377542/commits/6640ae7c7e7a517ed1decab6a9bd13361fd3c63e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocogitto/package.nix        | 45 ++++++++++++++++++++
 pkgs/development/tools/cocogitto/default.nix | 45 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/co/cocogitto/package.nix
 delete mode 100644 pkgs/development/tools/cocogitto/default.nix

diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
new file mode 100644
index 000000000000..4b0b7d5eb433
--- /dev/null
+++ b/pkgs/by-name/co/cocogitto/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  libgit2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cocogitto";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "oknozor";
+    repo = pname;
+    rev = version;
+    hash = "sha256-VorWk7E+I1hU8Hc+WF47+V483E/xPjf7Glqp7iA1t5g=";
+  };
+
+  cargoHash = "sha256-pjCLlti/6CITFLN3UxYujP/K6j2bSAu1OS1zw3YiSFM=";
+
+  # Test depend on git configuration that would likely exist in a normal user environment
+  # and might be failing to create the test repository it works in.
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [ libgit2 ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cog \
+      --bash <($out/bin/cog generate-completions bash) \
+      --fish <($out/bin/cog generate-completions fish) \
+      --zsh  <($out/bin/cog generate-completions zsh)
+  '';
+
+  meta = with lib; {
+    description = "Set of cli tools for the conventional commit and semver specifications";
+    mainProgram = "cog";
+    homepage = "https://github.com/oknozor/cocogitto";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
deleted file mode 100644
index 4b0b7d5eb433..000000000000
--- a/pkgs/development/tools/cocogitto/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-  libgit2,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cocogitto";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "oknozor";
-    repo = pname;
-    rev = version;
-    hash = "sha256-VorWk7E+I1hU8Hc+WF47+V483E/xPjf7Glqp7iA1t5g=";
-  };
-
-  cargoHash = "sha256-pjCLlti/6CITFLN3UxYujP/K6j2bSAu1OS1zw3YiSFM=";
-
-  # Test depend on git configuration that would likely exist in a normal user environment
-  # and might be failing to create the test repository it works in.
-  doCheck = false;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = [ libgit2 ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd cog \
-      --bash <($out/bin/cog generate-completions bash) \
-      --fish <($out/bin/cog generate-completions fish) \
-      --zsh  <($out/bin/cog generate-completions zsh)
-  '';
-
-  meta = with lib; {
-    description = "Set of cli tools for the conventional commit and semver specifications";
-    mainProgram = "cog";
-    homepage = "https://github.com/oknozor/cocogitto";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66284adf1c94..8d1a10599bb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -293,8 +293,6 @@ with pkgs;
     perlPackages = perl538Packages;
   };
 
-  cocogitto = callPackage ../development/tools/cocogitto { };
-
   coldsnap = callPackage ../tools/admin/coldsnap { };
 
   collision = callPackage ../applications/misc/collision { };
