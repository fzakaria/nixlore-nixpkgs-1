From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: add missing `meta.mainProgram`
Date: Mon, 25 Dec 2023 09:58:11 +0000
Message-ID: <276678.patch.a2ed961c894c@nixpkgs.nixlore.dev>
In-Reply-To: <276678@nixpkgs.nixlore.dev>
References: <276678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276678/commits/a2ed961c894c242fcffe27ad24cd27523dc5ec62
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hugo/default.nix | 57 ------------------------
 pkgs/by-name/hu/hugo/package.nix        | 59 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 59 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/misc/hugo/default.nix
 create mode 100644 pkgs/by-name/hu/hugo/package.nix

diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
deleted file mode 100644
index a593ecdb1ad0..000000000000
--- a/pkgs/applications/misc/hugo/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, buildPackages
-, testers
-, hugo
-}:
-
-buildGoModule rec {
-  pname = "hugo";
-  version = "0.121.1";
-
-  src = fetchFromGitHub {
-    owner = "gohugoio";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-XNOp0k2t5Tv4HKKz3ZqL/sAdiYedOACaZ/1T7t7/Q1A=";
-  };
-
-  vendorHash = "sha256-J/me67pC+YWjGIQP6q1c+vsSXFxXoLZV7AyDv3+606k=";
-
-  doCheck = false;
-
-  proxyVendor = true;
-
-  tags = [ "extended" ];
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs" ];
-
-  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
-    ${emulator} $out/bin/hugo gen man
-    installManPage man/*
-    installShellCompletion --cmd hugo \
-      --bash <(${emulator} $out/bin/hugo completion bash) \
-      --fish <(${emulator} $out/bin/hugo completion fish) \
-      --zsh  <(${emulator} $out/bin/hugo completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = hugo;
-    command = "hugo version";
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "A fast and modern static website engine";
-    homepage = "https://gohugo.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ schneefux Br1ght0ne Frostman ];
-  };
-}
diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
new file mode 100644
index 000000000000..3c2cce32fb2c
--- /dev/null
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -0,0 +1,59 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, buildPackages
+, testers
+, hugo
+}:
+
+buildGoModule rec {
+  pname = "hugo";
+  version = "0.121.1";
+
+  src = fetchFromGitHub {
+    owner = "gohugoio";
+    repo = "hugo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XNOp0k2t5Tv4HKKz3ZqL/sAdiYedOACaZ/1T7t7/Q1A=";
+  };
+
+  vendorHash = "sha256-J/me67pC+YWjGIQP6q1c+vsSXFxXoLZV7AyDv3+606k=";
+
+  doCheck = false;
+
+  proxyVendor = true;
+
+  tags = [ "extended" ];
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs" ];
+
+  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
+    ${emulator} $out/bin/hugo gen man
+    installManPage man/*
+    installShellCompletion --cmd hugo \
+      --bash <(${emulator} $out/bin/hugo completion bash) \
+      --fish <(${emulator} $out/bin/hugo completion fish) \
+      --zsh  <(${emulator} $out/bin/hugo completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = hugo;
+    command = "hugo version";
+    version = "v${version}";
+  };
+
+  meta = {
+    changelog = "https://github.com/gohugoio/hugo/releases/tag/v${version}";
+    description = "A fast and modern static website engine";
+    homepage = "https://gohugo.io";
+    license = lib.licenses.asl20;
+    mainProgram = "hugo";
+    maintainers = with lib.maintainers; [ schneefux Br1ght0ne Frostman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5a6f9df840..ebf23d7bcd2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32483,8 +32483,6 @@ with pkgs;
 
   huggle = libsForQt5.callPackage ../applications/misc/huggle { };
 
-  hugo = callPackage ../applications/misc/hugo { };
-
   ghosttohugo = callPackage ../applications/misc/ghosttohugo {};
 
   gatekeeper = callPackage ../applications/networking/cluster/gatekeeper { };
