From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildpack: moved to by-name
Date: Tue, 01 Oct 2024 05:25:18 +0000
Message-ID: <345645.patch.b5b06a23ec63@nixpkgs.nixlore.dev>
In-Reply-To: <345645@nixpkgs.nixlore.dev>
References: <345645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345645/commits/b5b06a23ec63f12ad68914bff7b977be9bedf087
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildpack/package.nix        | 49 ++++++++++++++++++++
 pkgs/development/tools/buildpack/default.nix | 49 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/bu/buildpack/package.nix
 delete mode 100644 pkgs/development/tools/buildpack/default.nix

diff --git a/pkgs/by-name/bu/buildpack/package.nix b/pkgs/by-name/bu/buildpack/package.nix
new file mode 100644
index 000000000000..548550164391
--- /dev/null
+++ b/pkgs/by-name/bu/buildpack/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+let
+  pname = "pack";
+  version = "0.35.1";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "buildpacks";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-iQkYtnobhAt73JMRrejk0DkOH1ZW2bqfZx05ZrDG5bA=";
+  };
+
+  vendorHash = "sha256-gp6Hd0MZxtUX0yYshFIGwrm6yY2pdSOtUs6xmzXBqc4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/pack" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/buildpacks/pack.Version=${version}"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd pack \
+      --zsh $(PACK_HOME=$PWD $out/bin/pack completion --shell zsh) \
+      --bash $(PACK_HOME=$PWD $out/bin/pack completion --shell bash) \
+      --fish $(PACK_HOME=$PWD $out/bin/pack completion --shell fish)
+  '';
+
+  meta = {
+    homepage = "https://buildpacks.io/";
+    changelog = "https://github.com/buildpacks/pack/releases/tag/v${version}";
+    description = "CLI for building apps using Cloud Native Buildpacks";
+    mainProgram = "pack";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/buildpack/default.nix b/pkgs/development/tools/buildpack/default.nix
deleted file mode 100644
index 548550164391..000000000000
--- a/pkgs/development/tools/buildpack/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-let
-  pname = "pack";
-  version = "0.35.1";
-in
-buildGoModule {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "buildpacks";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-iQkYtnobhAt73JMRrejk0DkOH1ZW2bqfZx05ZrDG5bA=";
-  };
-
-  vendorHash = "sha256-gp6Hd0MZxtUX0yYshFIGwrm6yY2pdSOtUs6xmzXBqc4=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  subPackages = [ "cmd/pack" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/buildpacks/pack.Version=${version}"
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd pack \
-      --zsh $(PACK_HOME=$PWD $out/bin/pack completion --shell zsh) \
-      --bash $(PACK_HOME=$PWD $out/bin/pack completion --shell bash) \
-      --fish $(PACK_HOME=$PWD $out/bin/pack completion --shell fish)
-  '';
-
-  meta = {
-    homepage = "https://buildpacks.io/";
-    changelog = "https://github.com/buildpacks/pack/releases/tag/v${version}";
-    description = "CLI for building apps using Cloud Native Buildpacks";
-    mainProgram = "pack";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 131cca72e54e..51dae615f91b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4189,8 +4189,6 @@ with pkgs;
 
   btrbk = callPackage ../tools/backup/btrbk { };
 
-  buildpack = callPackage ../development/tools/buildpack { };
-
   bonk = callPackage ../tools/misc/bonk { };
 
   bottom-rs = callPackage ../tools/misc/bottom-rs { };
