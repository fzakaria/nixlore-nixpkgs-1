From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symfony-cli: move to `pkgs/by-name`
Date: Wed, 06 Mar 2024 20:32:51 +0000
Message-ID: <293841.patch.732944001bb4@nixpkgs.nixlore.dev>
In-Reply-To: <293841@nixpkgs.nixlore.dev>
References: <293841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293841/commits/732944001bb4fd0af331bf8dd015f99c60dc44ec
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symfony-cli/package.nix       | 60 +++++++++++++++++++
 .../development/tools/symfony-cli/default.nix | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/sy/symfony-cli/package.nix
 delete mode 100644 pkgs/development/tools/symfony-cli/default.nix

diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
new file mode 100644
index 000000000000..e316ae832231
--- /dev/null
+++ b/pkgs/by-name/sy/symfony-cli/package.nix
@@ -0,0 +1,60 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, nix-update-script
+, testers
+, symfony-cli
+, nssTools
+, makeBinaryWrapper
+}:
+
+buildGoModule rec {
+  pname = "symfony-cli";
+  version = "5.8.8";
+  vendorHash = "sha256-ACK0JCaS1MOCgUi2DMEjIcKf/nMCcrdDyIdioBZv7qw=";
+
+  src = fetchFromGitHub {
+    owner = "symfony-cli";
+    repo = "symfony-cli";
+    rev = "v${version}";
+    hash = "sha256-GdmFRGyp4s5G5RTEFKjcrY/OpaEVCgRhNVJbY1F8vk0=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.channel=stable"
+  ];
+
+  buildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    mkdir $out/libexec
+    mv $out/bin/symfony-cli $out/libexec/symfony
+
+    makeBinaryWrapper $out/libexec/symfony $out/bin/symfony \
+      --prefix PATH : ${lib.makeBinPath [ nssTools ]}
+  '';
+
+  # Tests requires network access
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      inherit version;
+      package = symfony-cli;
+      command = "symfony version --no-ansi";
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/symfony-cli/symfony-cli/releases/tag/v${version}";
+    description = "Symfony CLI";
+    homepage = "https://github.com/symfony-cli/symfony-cli";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "symfony";
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
deleted file mode 100644
index e316ae832231..000000000000
--- a/pkgs/development/tools/symfony-cli/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, nix-update-script
-, testers
-, symfony-cli
-, nssTools
-, makeBinaryWrapper
-}:
-
-buildGoModule rec {
-  pname = "symfony-cli";
-  version = "5.8.8";
-  vendorHash = "sha256-ACK0JCaS1MOCgUi2DMEjIcKf/nMCcrdDyIdioBZv7qw=";
-
-  src = fetchFromGitHub {
-    owner = "symfony-cli";
-    repo = "symfony-cli";
-    rev = "v${version}";
-    hash = "sha256-GdmFRGyp4s5G5RTEFKjcrY/OpaEVCgRhNVJbY1F8vk0=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.channel=stable"
-  ];
-
-  buildInputs = [ makeBinaryWrapper ];
-
-  postInstall = ''
-    mkdir $out/libexec
-    mv $out/bin/symfony-cli $out/libexec/symfony
-
-    makeBinaryWrapper $out/libexec/symfony $out/bin/symfony \
-      --prefix PATH : ${lib.makeBinPath [ nssTools ]}
-  '';
-
-  # Tests requires network access
-  doCheck = false;
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      inherit version;
-      package = symfony-cli;
-      command = "symfony version --no-ansi";
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/symfony-cli/symfony-cli/releases/tag/v${version}";
-    description = "Symfony CLI";
-    homepage = "https://github.com/symfony-cli/symfony-cli";
-    license = lib.licenses.agpl3Plus;
-    mainProgram = "symfony";
-    maintainers = with lib.maintainers; [ drupol ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85a35a22b721..5bc91f15a86a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19961,8 +19961,6 @@ with pkgs;
 
   swiftformat = callPackage ../development/tools/swiftformat { };
 
-  symfony-cli = callPackage ../development/tools/symfony-cli { };
-
   swiftshader = callPackage ../development/libraries/swiftshader { };
 
   systemfd = callPackage ../development/tools/systemfd { };
