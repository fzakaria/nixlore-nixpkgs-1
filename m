From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goreleaser: move to pkgs/by-name
Date: Fri, 25 Oct 2024 01:44:39 +0000
Message-ID: <351063.patch.ae2a0a82c09a@nixpkgs.nixlore.dev>
In-Reply-To: <351063@nixpkgs.nixlore.dev>
References: <351063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351063/commits/ae2a0a82c09a1894a55fe758d38c7f7813bfc878
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 61 ++++++++++++++++++++++++++
 pkgs/tools/misc/goreleaser/default.nix | 61 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/go/goreleaser/package.nix
 delete mode 100644 pkgs/tools/misc/goreleaser/default.nix

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
new file mode 100644
index 000000000000..b450a68e9e8d
--- /dev/null
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, buildPackages
+, testers
+, goreleaser
+}:
+buildGoModule rec {
+  pname = "goreleaser";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "goreleaser";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-YKcduPxcXU1Ixexr/DxeVRfLxYdHNFcGNLbBiH6cIUU=";
+  };
+
+  vendorHash = "sha256-3gC2wZz3t6ObqAJ2g80kTrW2OEAyBptdqmN7cQKqZ/w=";
+
+  ldflags =
+    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
+
+  # tests expect the source files to be a build repo
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    let emulator = stdenv.hostPlatform.emulator buildPackages;
+    in ''
+      ${emulator} $out/bin/goreleaser man > goreleaser.1
+      installManPage ./goreleaser.1
+      installShellCompletion --cmd goreleaser \
+        --bash <(${emulator} $out/bin/goreleaser completion bash) \
+        --fish <(${emulator} $out/bin/goreleaser completion fish) \
+        --zsh  <(${emulator} $out/bin/goreleaser completion zsh)
+    '';
+
+  passthru.tests.version = testers.testVersion {
+    package = goreleaser;
+    command = "goreleaser -v";
+    inherit version;
+  };
+
+  meta = with lib; {
+    description = "Deliver Go binaries as fast and easily as possible";
+    homepage = "https://goreleaser.com";
+    maintainers = with maintainers; [
+      c0deaddict
+      sarcasticadmin
+      techknowlogick
+      developer-guy
+      caarlos0
+    ];
+    license = licenses.mit;
+    mainProgram = "goreleaser";
+  };
+}
diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
deleted file mode 100644
index b450a68e9e8d..000000000000
--- a/pkgs/tools/misc/goreleaser/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, buildPackages
-, testers
-, goreleaser
-}:
-buildGoModule rec {
-  pname = "goreleaser";
-  version = "2.3.2";
-
-  src = fetchFromGitHub {
-    owner = "goreleaser";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-YKcduPxcXU1Ixexr/DxeVRfLxYdHNFcGNLbBiH6cIUU=";
-  };
-
-  vendorHash = "sha256-3gC2wZz3t6ObqAJ2g80kTrW2OEAyBptdqmN7cQKqZ/w=";
-
-  ldflags =
-    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
-
-  # tests expect the source files to be a build repo
-  doCheck = false;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall =
-    let emulator = stdenv.hostPlatform.emulator buildPackages;
-    in ''
-      ${emulator} $out/bin/goreleaser man > goreleaser.1
-      installManPage ./goreleaser.1
-      installShellCompletion --cmd goreleaser \
-        --bash <(${emulator} $out/bin/goreleaser completion bash) \
-        --fish <(${emulator} $out/bin/goreleaser completion fish) \
-        --zsh  <(${emulator} $out/bin/goreleaser completion zsh)
-    '';
-
-  passthru.tests.version = testers.testVersion {
-    package = goreleaser;
-    command = "goreleaser -v";
-    inherit version;
-  };
-
-  meta = with lib; {
-    description = "Deliver Go binaries as fast and easily as possible";
-    homepage = "https://goreleaser.com";
-    maintainers = with maintainers; [
-      c0deaddict
-      sarcasticadmin
-      techknowlogick
-      developer-guy
-      caarlos0
-    ];
-    license = licenses.mit;
-    mainProgram = "goreleaser";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a83767058ee7..ba27fa529b6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8066,8 +8066,6 @@ with pkgs;
 
   gopro = callPackage ../tools/video/gopro { };
 
-  goreleaser = callPackage ../tools/misc/goreleaser { };
-
   goreplay = callPackage ../tools/networking/goreplay { };
 
   gost = callPackage ../tools/networking/gost { };
