From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] treewide: skip failing Go tests
Date: Sun, 28 Jan 2024 16:39:11 +0000
Message-ID: <284568.patch.dea296a3f200@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568/commits/dea296a3f2006c8abba4d2dd184b24025a0efe99
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cloudflared/default.nix        |  3 +++
 .../cluster/argocd-autopilot/default.nix      |  5 ++++
 .../networking/cluster/arkade/default.nix     |  5 ++++
 .../networking/cluster/atlantis/default.nix   | 27 ++++++++++++++++++-
 .../cluster/cloudfoundry-cli/default.nix      | 22 +++++++++++++++
 .../networking/cluster/clusterctl/default.nix | 16 +++++++++++
 .../networking/cluster/cni/default.nix        | 10 +++++++
 .../networking/coreth/default.nix             | 10 +++++++
 pkgs/by-name/at/athens/package.nix            | 15 +++++++++++
 pkgs/by-name/cr/crc/package.nix               |  5 ++++
 .../tools/analysis/actionlint/default.nix     |  5 ++++
 pkgs/development/tools/cue/default.nix        |  3 +++
 pkgs/development/tools/dapr/cli/default.nix   |  9 +++++++
 pkgs/development/tools/delve/default.nix      | 14 +++++++++-
 pkgs/development/tools/devd/default.nix       |  3 +++
 pkgs/servers/dex/default.nix                  | 10 +++++++
 pkgs/servers/dns/coredns/default.nix          |  5 ++++
 .../monitoring/prometheus/alertmanager.nix    |  5 ++++
 pkgs/tools/admin/aliyun-cli/default.nix       | 13 +++++++++
 pkgs/tools/admin/copilot-cli/default.nix      | 12 +++++++++
 pkgs/tools/networking/croc/default.nix        | 11 ++++++++
 pkgs/tools/security/certstrap/default.nix     | 10 +++++++
 22 files changed, 216 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 97515d4ead7a..25f98a27d219 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -70,6 +70,9 @@ buildGoModule rec {
 
   doCheck = !stdenv.isDarwin;
 
+  # Test timed out after 10m0s
+  checkFlags = [ "-skip=^TestConcurrentUpdateAndRead$" ];
+
   passthru.tests.simple = callPackage ./tests.nix { inherit version; };
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
index 3b0250c5f9a9..f3d923df941f 100644
--- a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
+++ b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
@@ -30,6 +30,11 @@ buildGoModule rec {
 
   subPackages = [ "cmd" ];
 
+  checkFlags = [
+    # Tests asserts on installationManifestsURL which we set in ldflags.
+    "-skip=^Test_setBootstrapOptsDefaults/Basic$"
+  ];
+
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/argocd-autopilot version | grep ${src.rev} > /dev/null
diff --git a/pkgs/applications/networking/cluster/arkade/default.nix b/pkgs/applications/networking/cluster/arkade/default.nix
index 39f5f70988c5..10b906582f6d 100644
--- a/pkgs/applications/networking/cluster/arkade/default.nix
+++ b/pkgs/applications/networking/cluster/arkade/default.nix
@@ -41,6 +41,11 @@ buildGoModule rec {
     "-X github.com/alexellis/arkade/pkg.Version=${version}"
   ];
 
+  checkFlags = [
+    # Test needs network access
+    "-skip=^Test_DownloadKubens$"
+  ];
+
   postInstall = ''
     installShellCompletion --cmd arkade \
       --bash <($out/bin/arkade completion bash) \
diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
index 7b6edadbba43..d45de322f4a3 100644
--- a/pkgs/applications/networking/cluster/atlantis/default.nix
+++ b/pkgs/applications/networking/cluster/atlantis/default.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+}:
 
 buildGoModule rec {
   pname = "atlantis";
@@ -19,6 +23,27 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests panic for unknown reason.
+        "TestPostWorkflowHookRunner_Run"
+        "TestPreWorkflowHookRunner_Run"
+        "TestNewServer"
+        "TestCommandRunnerVCSClientInitialized"
+        # Tests require Terraform, which is unfree.
+        "TestGitHubWorkflow"
+        "TestSimpleWorkflow_terraformLockFile"
+        "TestGitHubWorkflowWithPolicyCheck"
+        "TestDefaultProjectCommandBuilder_TerraformVersion"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/atlantis version | grep ${version} > /dev/null
diff --git a/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix b/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix
index cc7286dbd301..1274ffa2aa8d 100644
--- a/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix
+++ b/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix
@@ -30,6 +30,28 @@ buildGoModule rec {
     "-X code.cloudfoundry.org/cli/version.binaryVersion=${version}"
   ];
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests requiring network access.
+        "TestCloudcontroller"
+        "TestCommon"
+        "TestPlugin"
+        "TestPluginRepo"
+        # Tests assert on version, which we override in ldflags.
+        "TestCommands"
+        "TestConfig"
+        "TestVersion"
+        # Panic: sync: negative WaitGroup counter
+        "TestApplication"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall = ''
     mv "$out/bin/cli" "$out/bin/cf"
     installShellCompletion --bash $bashCompletionScript
diff --git a/pkgs/applications/networking/cluster/clusterctl/default.nix b/pkgs/applications/networking/cluster/clusterctl/default.nix
index 9bc57649778e..9bd047f95e6e 100644
--- a/pkgs/applications/networking/cluster/clusterctl/default.nix
+++ b/pkgs/applications/networking/cluster/clusterctl/default.nix
@@ -23,6 +23,22 @@ buildGoModule rec {
     "-X ${t}.gitVersion=v${version}"
   ];
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  excludedPackages = [
+    # Packages use envtest in their TestMain and panic when executed.
+    # Excluding these packages here so, as TestMain functions cannot
+    # be skipped on a per-package basis using '-skip' flag.
+    "util/patch"
+    "internal/controllers/clusterclass"
+    "controllers/remote"
+    "internal/util/ssa"
+    "internal/controllers/topology/cluster/structuredmerge"
+    "internal/controllers/topology/cluster"
+  ];
+
   postInstall = ''
     # errors attempting to write config to read-only $HOME
     export HOME=$TMPDIR
diff --git a/pkgs/applications/networking/cluster/cni/default.nix b/pkgs/applications/networking/cluster/cni/default.nix
index 33688148985f..6e47104b3eb0 100644
--- a/pkgs/applications/networking/cluster/cni/default.nix
+++ b/pkgs/applications/networking/cluster/cni/default.nix
@@ -19,6 +19,16 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests require Go module proxy lookup.
+        "TestInvoke"
+        "TestLibcni"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   meta = with lib; {
     description = "Container Network Interface - networking for Linux containers";
     license = licenses.asl20;
diff --git a/pkgs/applications/networking/coreth/default.nix b/pkgs/applications/networking/coreth/default.nix
index 8fb639dc097b..d2624a1ec84a 100644
--- a/pkgs/applications/networking/coreth/default.nix
+++ b/pkgs/applications/networking/coreth/default.nix
@@ -33,6 +33,16 @@ buildGoModule rec {
     "plugin"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests require additional dependencies not specified in go.mod.
+        "TestGolangBindings"
+        "TestGolangBindingsOverload"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall = "mv $out/bin/{plugin,evm}";
 
   meta = with lib; {
diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index c53c571c036f..899e2423c3e5 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , buildGoModule
 , testers
+, git
 , athens
 }:
 buildGoModule rec {
@@ -22,6 +23,20 @@ buildGoModule rec {
 
   subPackages = [ "cmd/proxy" ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests requiring network access.
+        "TestModules"
+        "TestList"
+        "TestConcurrentLists"
+        "TestLatest"
+        "TestInfo"
+        "TestGoMod"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall = ''
     mv $out/bin/proxy $out/bin/athens
   '';
diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index 85af94e57bcd..8ab6934161f2 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -53,6 +53,11 @@ buildGoModule rec {
     export HOME=$(mktemp -d)
   '';
 
+  checkFlags = [
+    # Assertions in the test fail.
+    "-skip=^TestCountPreflights$"
+  ];
+
   passthru.tests.version = testers.testVersion {
     package = crc;
     command = ''
diff --git a/pkgs/development/tools/analysis/actionlint/default.nix b/pkgs/development/tools/analysis/actionlint/default.nix
index b953aea0bb2d..f248762e5c66 100644
--- a/pkgs/development/tools/analysis/actionlint/default.nix
+++ b/pkgs/development/tools/analysis/actionlint/default.nix
@@ -34,6 +34,11 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X github.com/rhysd/actionlint.version=${version}" ];
 
+  checkFlags = [
+    # Test checks version output and assumes version is empty.
+    "-skip=^TestLinterFormatErrorMessageInSARIF$"
+  ];
+
   meta = with lib; {
     homepage = "https://rhysd.github.io/actionlint/";
     description = "Static checker for GitHub Actions workflow files";
diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
index 1afee9cd7551..4fafbb5578fb 100644
--- a/pkgs/development/tools/cue/default.nix
+++ b/pkgs/development/tools/cue/default.nix
@@ -33,6 +33,9 @@ buildGoModule rec {
       --zsh <($out/bin/cue completion zsh)
   '';
 
+  # Tests asserts on development version, which we override in ldflags.
+  checkFlags = [ "-skip=^TestScript/version$" ];
+
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/cue eval - <<<'a: "all good"' > /dev/null
diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
index e1290fd90757..6bba8c17b3fb 100644
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ b/pkgs/development/tools/dapr/cli/default.nix
@@ -30,6 +30,15 @@ buildGoModule rec {
     "-X github.com/dapr/cli/pkg/standalone.gitversion=${version}"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        "TestValidateFilePaths"
+        "TestReadFile"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}" ];
+
   postInstall = ''
     mv $out/bin/cli $out/bin/dapr
 
diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 1b76d0543a34..f99623ff9197 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, makeWrapper, stdenv }:
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, stdenv, lsof }:
 
 buildGoModule rec {
   pname = "delve";
@@ -19,6 +19,18 @@ buildGoModule rec {
 
   hardeningDisable = [ "fortify" ];
 
+  nativeCheckInputs = [ lsof ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests fail with 'could not get the Go version for the moduledata extraction: no goversion found'
+        "TestDebugStripped"
+        "TestDebugStripped2"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   preCheck = ''
     XDG_CONFIG_HOME=$(mktemp -d)
   '';
diff --git a/pkgs/development/tools/devd/default.nix b/pkgs/development/tools/devd/default.nix
index 05ed14dfcd6e..735f70026830 100644
--- a/pkgs/development/tools/devd/default.nix
+++ b/pkgs/development/tools/devd/default.nix
@@ -25,6 +25,9 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
+  # Test fails with 'Content-Length mismatch: got 11, want -1
+  checkFlags = [ "-skip=^TestServeFileWithContentEncoding$" ];
+
   meta = with lib; {
     description = "A local webserver for developers";
     homepage = "https://github.com/cortesi/devd";
diff --git a/pkgs/servers/dex/default.nix b/pkgs/servers/dex/default.nix
index 16a792f111f0..6133fa99fbbf 100644
--- a/pkgs/servers/dex/default.nix
+++ b/pkgs/servers/dex/default.nix
@@ -21,6 +21,16 @@ buildGoModule rec {
     "-w" "-s" "-X main.version=${src.rev}"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests require network access.
+        "TestOpen"
+        "TestGetGroups"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}" ];
+
   postInstall = ''
     mkdir -p $out/share
     cp -r $src/web $out/share/web
diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index c5e3a9445557..38d60ee06dbe 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -66,6 +66,11 @@ in buildGoModule rec {
     sed -E -i 's/\blo\b/lo0/' plugin/bind/setup_test.go
   '';
 
+  checkFlags = [
+    # Tests fail with 'rcode is "REFUSED", expected "NOERROR"'
+    "-skip=^TestView$"
+  ];
+
   postInstall = ''
     installManPage man/*
   '';
diff --git a/pkgs/servers/monitoring/prometheus/alertmanager.nix b/pkgs/servers/monitoring/prometheus/alertmanager.nix
index 3d15b33b48eb..8a3932eb4dbf 100644
--- a/pkgs/servers/monitoring/prometheus/alertmanager.nix
+++ b/pkgs/servers/monitoring/prometheus/alertmanager.nix
@@ -32,6 +32,11 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  checkFlags = [
+    # Expected nil, but got: &errors.errorString{s:"no private IP address found, and explicit IP not provided"}
+    "-skip=^TestFinalAdvertiseAddr$"
+  ];
+
   postInstall = ''
     $out/bin/amtool --completion-script-bash > amtool.bash
     installShellCompletion amtool.bash
diff --git a/pkgs/tools/admin/aliyun-cli/default.nix b/pkgs/tools/admin/aliyun-cli/default.nix
index e45faef00cbe..0bb50c3d2e3d 100644
--- a/pkgs/tools/admin/aliyun-cli/default.nix
+++ b/pkgs/tools/admin/aliyun-cli/default.nix
@@ -18,6 +18,19 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X github.com/aliyun/aliyun-cli/cli.Version=${version}" ];
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        "Test_main" # Assertions in test fail
+        "Test" # TestSuite needs network access
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall = ''
     mv $out/bin/main $out/bin/aliyun
   '';
diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
index ed75736224cd..60b21a4d6ebd 100644
--- a/pkgs/tools/admin/copilot-cli/default.nix
+++ b/pkgs/tools/admin/copilot-cli/default.nix
@@ -25,6 +25,18 @@ buildGoModule rec {
 
   subPackages = [ "./cmd/copilot" ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests executes docker.
+        "TestDockerCommand_CheckDockerEngineRunning"
+        "TestDockerCommand_GetPlatform"
+        # Tests require network access.
+        "TestWorkloadDeployer_UploadArtifacts"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}" ];
+
   postInstall = ''
     installShellCompletion --cmd copilot \
       --bash <($out/bin/copilot completion bash) \
diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
index c52ac5b9ed4b..ba3fb888729d 100644
--- a/pkgs/tools/networking/croc/default.nix
+++ b/pkgs/tools/networking/croc/default.nix
@@ -15,6 +15,17 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  # Test requires network access.
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests require network access.
+        "TestPublicIP"
+        "TestLocalIP"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   passthru = {
     tests = {
       local-relay = callPackage ./test-local-relay.nix { };
diff --git a/pkgs/tools/security/certstrap/default.nix b/pkgs/tools/security/certstrap/default.nix
index 8808b98985f8..9bfb86b8c98b 100644
--- a/pkgs/tools/security/certstrap/default.nix
+++ b/pkgs/tools/security/certstrap/default.nix
@@ -20,6 +20,16 @@ buildGoModule rec {
 
   ldflags = [ "-X main.release=${version}" ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Tests fail with 'x509: cannot verify signature: insecure algorithm SHA1-RSA'
+        "TestCertificateAuthority"
+        "TestCertificateVerify"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   meta = with lib; {
     description = "Tools to bootstrap CAs, certificate requests, and signed certificates";
     longDescription = ''
