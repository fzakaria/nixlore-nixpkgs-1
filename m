From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlas: move to by-name
Date: Wed, 28 Aug 2024 07:20:57 +0000
Message-ID: <337881.patch.4a7b3001ab41@nixpkgs.nixlore.dev>
In-Reply-To: <337881@nixpkgs.nixlore.dev>
References: <337881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337881/commits/4a7b3001ab418d5bab8e7dadf5ba8ddc36469535
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlas/package.nix             | 46 +++++++++++++++++++
 .../tools/database/atlas/default.nix          | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/at/atlas/package.nix
 delete mode 100644 pkgs/development/tools/database/atlas/default.nix

diff --git a/pkgs/by-name/at/atlas/package.nix b/pkgs/by-name/at/atlas/package.nix
new file mode 100644
index 000000000000..b4431c688a55
--- /dev/null
+++ b/pkgs/by-name/at/atlas/package.nix
@@ -0,0 +1,46 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, atlas }:
+
+buildGoModule rec {
+  pname = "atlas";
+  version = "0.26.0";
+
+  src = fetchFromGitHub {
+    owner = "ariga";
+    repo = "atlas";
+    rev = "v${version}";
+    hash = "sha256-QSm8KfpygHkXulwBrTG18l3pVEB32xj3HwezjZzJFl8=";
+  };
+
+  modRoot = "cmd/atlas";
+
+  proxyVendor = true;
+  vendorHash = "sha256-9K4zsly00dis3pYR++vXy0E8buKR6uOAmqw8IVYGXGM=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X ariga.io/atlas/cmd/atlas/internal/cmdapi.version=v${version}" ];
+
+  subPackages = [ "." ];
+
+  postInstall = ''
+    installShellCompletion --cmd atlas \
+      --bash <($out/bin/atlas completion bash) \
+      --fish <($out/bin/atlas completion fish) \
+      --zsh <($out/bin/atlas completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = atlas;
+    command = "atlas version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Modern tool for managing database schemas";
+    homepage = "https://atlasgo.io/";
+    changelog = "https://github.com/ariga/atlas/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "atlas";
+  };
+}
diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
deleted file mode 100644
index b4431c688a55..000000000000
--- a/pkgs/development/tools/database/atlas/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, atlas }:
-
-buildGoModule rec {
-  pname = "atlas";
-  version = "0.26.0";
-
-  src = fetchFromGitHub {
-    owner = "ariga";
-    repo = "atlas";
-    rev = "v${version}";
-    hash = "sha256-QSm8KfpygHkXulwBrTG18l3pVEB32xj3HwezjZzJFl8=";
-  };
-
-  modRoot = "cmd/atlas";
-
-  proxyVendor = true;
-  vendorHash = "sha256-9K4zsly00dis3pYR++vXy0E8buKR6uOAmqw8IVYGXGM=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X ariga.io/atlas/cmd/atlas/internal/cmdapi.version=v${version}" ];
-
-  subPackages = [ "." ];
-
-  postInstall = ''
-    installShellCompletion --cmd atlas \
-      --bash <($out/bin/atlas completion bash) \
-      --fish <($out/bin/atlas completion fish) \
-      --zsh <($out/bin/atlas completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = atlas;
-    command = "atlas version";
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "Modern tool for managing database schemas";
-    homepage = "https://atlasgo.io/";
-    changelog = "https://github.com/ariga/atlas/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "atlas";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00d7e4813468..1c30fe363373 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4023,8 +4023,6 @@ with pkgs;
 
   atftp = callPackage ../tools/networking/atftp { };
 
-  atlas = callPackage ../development/tools/database/atlas { };
-
   authoscope = callPackage ../tools/security/authoscope {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
