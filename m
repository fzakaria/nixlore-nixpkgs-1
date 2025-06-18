From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mockery_2: init at 2.53.3
Date: Wed, 18 Jun 2025 14:43:06 +0000
Message-ID: <417877.patch.6092e7e42585@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877/commits/6092e7e4258569419365593c66fd11a96a1668c5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added go-mockery_2 to give users options while v2 is still supported upstream.
---
 doc/release-notes/rl-2511.section.md     |  2 +-
 pkgs/by-name/gi/git-team/package.nix     |  4 +-
 pkgs/by-name/go/go-mockery_2/package.nix | 51 ++++++++++++++++++++++++
 pkgs/by-name/op/opencloud/package.nix    |  4 +-
 4 files changed, 56 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/go/go-mockery_2/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 3538d45a7817..3871e9ad9a57 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -43,7 +43,7 @@
   of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
   make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_3;` in your configuration.
 
-- `go-mockery` has been updated to v3. For migration instructions see the [upstream documentation](https://vektra.github.io/mockery/latest/v3/).
+- `go-mockery` has been updated to v3. For migration instructions see the [upstream documentation](https://vektra.github.io/mockery/latest/v3/). If v2 is still required `go-mockery_v2` has been added but will be removed on or before 2029-12-31 in-line with it's [upstream support lifecycle](https://vektra.github.io/mockery/
 
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
diff --git a/pkgs/by-name/gi/git-team/package.nix b/pkgs/by-name/gi/git-team/package.nix
index 081c8dc5e71d..6fb27115e1a4 100644
--- a/pkgs/by-name/gi/git-team/package.nix
+++ b/pkgs/by-name/gi/git-team/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  go-mockery,
+  go-mockery_2,
   installShellFiles,
 }:
 
@@ -20,7 +20,7 @@ buildGoModule rec {
   vendorHash = "sha256-NTOUL1oE2IhgLyYYHwRCMW5yCxIRxUwqkfuhSSBXf6A=";
 
   nativeBuildInputs = [
-    go-mockery
+    go-mockery_2
     installShellFiles
   ];
 
diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
new file mode 100644
index 000000000000..09243bb05618
--- /dev/null
+++ b/pkgs/by-name/go/go-mockery_2/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  go-task,
+  gotestsum,
+  getent,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-mockery_2";
+  # supported upstream until 2029-12-31
+  # https://vektra.github.io/mockery/latest/v3/#v2-support-lifecycle
+  version = "2.53.3";
+
+  src = fetchFromGitHub {
+    owner = "vektra";
+    repo = "mockery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X0cHpv4o6pzgjg7+ULCuFkspeff95WFtJbVHqy4LxAg=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-AQY4x2bLqMwHIjoKHzEm1hebR29gRs3LJN8i00Uup5o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/vektra/mockery/v${lib.versions.major finalAttrs.version}/pkg/logging.SemVer=v${finalAttrs.version}"
+  ];
+
+  env.CGO_ENABLED = false;
+
+  subPackages = [ "." ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/vektra/mockery";
+    description = "Mock code autogenerator for Golang - v2";
+    maintainers = with lib.maintainers; [
+      fbrs
+      jk
+    ];
+    mainProgram = "mockery";
+    license = lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 38b2c3b12e95..fba36cf7d518 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -6,7 +6,7 @@
   ncurses,
   gettext,
   pigeon,
-  go-mockery,
+  go-mockery_2,
   protoc-go-inject-tag,
   libxcrypt,
   vips,
@@ -76,7 +76,7 @@ buildGoModule rec {
     ncurses
     gettext
     pigeon
-    go-mockery
+    go-mockery_2
     protoc-go-inject-tag
     pkg-config
   ];
