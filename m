From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] consul: 1.18.0 -> 1.8.1
Date: Sat, 30 Mar 2024 03:08:50 +0000
Message-ID: <300155.patch.26425f36033d@nixpkgs.nixlore.dev>
In-Reply-To: <300155@nixpkgs.nixlore.dev>
References: <300155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300155/commits/26425f36033dd75741d5b1451791b02a165f1277
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul/package.nix | 67 ++++++++++++++++++++++++++++++
 pkgs/servers/consul/default.nix    | 47 ---------------------
 2 files changed, 67 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/co/consul/package.nix
 delete mode 100644 pkgs/servers/consul/default.nix

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
new file mode 100644
index 000000000000..523edd32333e
--- /dev/null
+++ b/pkgs/by-name/co/consul/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "consul";
+  version = "1.18.1";
+
+  # Note: Currently only release tags are supported, because they have the Consul UI
+  # vendored. See
+  #   https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834
+  # If you want to use a non-release commit as `src`, you probably want to improve
+  # this derivation so that it can build the UI's JavaScript from source.
+  # See https://github.com/NixOS/nixpkgs/pull/49082 for something like that.
+  # Or, if you want to patch something that doesn't touch the UI, you may want
+  # to apply your changes as patches on top of a release commit.
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-r1xdz1rjvbvB93hRpvTNQwSqQLOJwqMhqCiXdIttY10=";
+  };
+
+  # This corresponds to paths with package main - normally unneeded but consul
+  # has a split module structure in one repo
+  subPackages = [
+    "."
+    "connect/certgen"
+  ];
+
+  vendorHash = "sha256-DcpEHJ88Ehz5m+ddMd44mYTz0agwYhoels5jWJzu1EM=";
+
+  doCheck = false;
+
+  ldflags = [
+    "-X github.com/hashicorp/consul/version.GitDescribe=v${version}"
+    "-X github.com/hashicorp/consul/version.Version=${version}"
+    "-X github.com/hashicorp/consul/version.VersionPrerelease="
+  ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) consul;
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Tool for service discovery, monitoring and configuration";
+    changelog = "https://github.com/hashicorp/consul/releases/tag/v${version}";
+    homepage = "https://www.consul.io/";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.bsl11;
+    maintainers = with maintainers; [
+      pradeepchhetri
+      vdemeester
+      nh2
+      techknowlogick
+    ];
+    mainProgram = "consul";
+  };
+}
diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
deleted file mode 100644
index 7b29967c91b1..000000000000
--- a/pkgs/servers/consul/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
-
-buildGoModule rec {
-  pname = "consul";
-  version = "1.18.0";
-
-  # Note: Currently only release tags are supported, because they have the Consul UI
-  # vendored. See
-  #   https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834
-  # If you want to use a non-release commit as `src`, you probably want to improve
-  # this derivation so that it can build the UI's JavaScript from source.
-  # See https://github.com/NixOS/nixpkgs/pull/49082 for something like that.
-  # Or, if you want to patch something that doesn't touch the UI, you may want
-  # to apply your changes as patches on top of a release commit.
-  src = fetchFromGitHub {
-    owner = "hashicorp";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Xhh6Rrcv/FoBjzhWR59gQ/R4A3ynqWYS8djNe3CnGCE=";
-  };
-
-  passthru.tests.consul = nixosTests.consul;
-
-  # This corresponds to paths with package main - normally unneeded but consul
-  # has a split module structure in one repo
-  subPackages = ["." "connect/certgen"];
-
-  vendorHash = "sha256-pNFjLXjtgsK8fjCCmjYclZw1GM4BfyzkTuaRCRIMJ3c=";
-
-  doCheck = false;
-
-  ldflags = [
-    "-X github.com/hashicorp/consul/version.GitDescribe=v${version}"
-    "-X github.com/hashicorp/consul/version.Version=${version}"
-    "-X github.com/hashicorp/consul/version.VersionPrerelease="
-  ];
-
-  meta = with lib; {
-    description = "Tool for service discovery, monitoring and configuration";
-    changelog = "https://github.com/hashicorp/consul/releases/tag/v${version}";
-    homepage = "https://www.consul.io/";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.bsl11;
-    maintainers = with maintainers; [ pradeepchhetri vdemeester nh2 techknowlogick];
-    mainProgram = "consul";
-  };
-}
