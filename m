From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-cli,tctl: pack as two seperated packages
Date: Wed, 18 Sep 2024 02:22:13 +0000
Message-ID: <342695.patch.867edecc3b7b@nixpkgs.nixlore.dev>
In-Reply-To: <342695@nixpkgs.nixlore.dev>
References: <342695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342695/commits/867edecc3b7b76c18b1f68a9573ebb5296ad3438
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../temporal-cli/darwin-sandbox-fix.patch     |  20 ---
 .../cluster/temporal-cli/default.nix          | 118 ------------------
 pkgs/by-name/tc/tctl/darwin-sandbox-fix.patch |  20 +++
 pkgs/by-name/tc/tctl/package.nix              |  57 +++++++++
 .../te/temporal-cli/darwin-sandbox-fix.patch  |  20 +++
 pkgs/by-name/te/temporal-cli/package.nix      |  65 ++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 162 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/temporal-cli/darwin-sandbox-fix.patch
 delete mode 100644 pkgs/applications/networking/cluster/temporal-cli/default.nix
 create mode 100644 pkgs/by-name/tc/tctl/darwin-sandbox-fix.patch
 create mode 100644 pkgs/by-name/tc/tctl/package.nix
 create mode 100644 pkgs/by-name/te/temporal-cli/darwin-sandbox-fix.patch
 create mode 100644 pkgs/by-name/te/temporal-cli/package.nix

diff --git a/pkgs/applications/networking/cluster/temporal-cli/darwin-sandbox-fix.patch b/pkgs/applications/networking/cluster/temporal-cli/darwin-sandbox-fix.patch
deleted file mode 100644
index b390d492467c..000000000000
--- a/pkgs/applications/networking/cluster/temporal-cli/darwin-sandbox-fix.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
-+++ vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
-@@ -696,7 +696,7 @@ func init() {
- 	// Load protocols
- 	data, err := ioutil.ReadFile("/etc/protocols")
- 	if err != nil {
--		if !os.IsNotExist(err) {
-+		if !os.IsNotExist(err) && !os.IsPermission(err) {
- 			panic(err)
- 		}
- 
-@@ -732,7 +732,7 @@ func init() {
- 	// Load services
- 	data, err = ioutil.ReadFile("/etc/services")
- 	if err != nil {
--		if !os.IsNotExist(err) {
-+		if !os.IsNotExist(err) && !os.IsPermission(err) {
- 			panic(err)
- 		}
- 
diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
deleted file mode 100644
index 101d3baa6c5d..000000000000
--- a/pkgs/applications/networking/cluster/temporal-cli/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule, installShellFiles, symlinkJoin, stdenv }:
-
-let
-  metaCommon = with lib; {
-    description = "Command-line interface for running Temporal Server and interacting with Workflows, Activities, Namespaces, and other parts of Temporal";
-    homepage = "https://docs.temporal.io/cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-
-  overrideModAttrs = old: {
-    # https://gitlab.com/cznic/libc/-/merge_requests/10
-    postBuild = ''
-      patch -p0 < ${./darwin-sandbox-fix.patch}
-    '';
-  };
-
-  tctl-next = buildGoModule rec {
-    pname = "tctl-next";
-    version = "1.0.0";
-
-    src = fetchFromGitHub {
-      owner = "temporalio";
-      repo = "cli";
-      rev = "v${version}";
-      hash = "sha256-y0C2z2iMMQSG5+xGngZ98+ixIgbvaQxPdAWuPbEbBAY=";
-    };
-
-    vendorHash = "sha256-zhGqDHdVGg7eGnw5L3eSyXKBTjp85ir5zrtf7HbXmC0=";
-
-    inherit overrideModAttrs;
-
-    nativeBuildInputs = [ installShellFiles ];
-
-    excludedPackages = [ "./cmd/docgen" "./tests" ];
-
-    ldflags = [
-      "-s"
-      "-w"
-      "-X github.com/temporalio/cli/temporalcli.Version=${version}"
-    ];
-
-    # Tests fail with x86 on macOS Rosetta 2
-    doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
-
-    preCheck = ''
-      export HOME="$(mktemp -d)"
-    '';
-
-    postInstall = ''
-      installShellCompletion --cmd temporal \
-        --bash <($out/bin/temporal completion bash) \
-        --fish <($out/bin/temporal completion fish) \
-        --zsh <($out/bin/temporal completion zsh)
-    '';
-
-    __darwinAllowLocalNetworking = true;
-
-    meta = metaCommon // {
-      mainProgram = "temporal";
-    };
-  };
-
-  tctl = buildGoModule rec {
-    pname = "tctl";
-    version = "1.18.1";
-
-    src = fetchFromGitHub {
-      owner = "temporalio";
-      repo = "tctl";
-      rev = "v${version}";
-      hash = "sha256-LX4hyPme+mkNmPvrTHIT5Ow3QM8BTAB7MXSY1fa8tSk=";
-    };
-
-    vendorHash = "sha256-294lnUKnXNrN6fJ+98ub7LwsJ9aT+FzWCB3nryfAlCI=";
-
-    inherit overrideModAttrs;
-
-    nativeBuildInputs = [ installShellFiles ];
-
-    excludedPackages = [ "./cmd/copyright" ];
-
-    ldflags = [ "-s" "-w" ];
-
-    preCheck = ''
-      export HOME="$(mktemp -d)"
-    '';
-
-    postInstall = ''
-      installShellCompletion --cmd tctl \
-        --bash <($out/bin/tctl completion bash) \
-        --zsh <($out/bin/tctl completion zsh)
-    '';
-
-    __darwinAllowLocalNetworking = true;
-
-    meta = metaCommon // {
-      mainProgram = "tctl";
-    };
-  };
-in
-symlinkJoin rec {
-  pname = "temporal-cli";
-  inherit (tctl) version;
-  name = "${pname}-${version}";
-
-  paths = [
-    tctl-next
-    tctl
-  ];
-
-  passthru = { inherit tctl tctl-next; };
-
-  meta = metaCommon // {
-    mainProgram = "temporal";
-    platforms = lib.unique (lib.concatMap (drv: drv.meta.platforms) paths);
-  };
-}
diff --git a/pkgs/by-name/tc/tctl/darwin-sandbox-fix.patch b/pkgs/by-name/tc/tctl/darwin-sandbox-fix.patch
new file mode 100644
index 000000000000..1e44470179ef
--- /dev/null
+++ b/pkgs/by-name/tc/tctl/darwin-sandbox-fix.patch
@@ -0,0 +1,20 @@
+--- vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
++++ vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
+@@ -696,7 +696,7 @@ func init() {
+ 	// Load protocols
+ 	data, err := ioutil.ReadFile("/etc/protocols")
+ 	if err != nil {
+-		if !os.IsNotExist(err) {
++		if !os.IsNotExist(err) && !os.IsPermission(err) {
+ 			panic(err)
+ 		}
+ 
+@@ -732,7 +732,7 @@ func init() {
+ 	// Load services
+ 	data, err = ioutil.ReadFile("/etc/services")
+ 	if err != nil {
+-		if !os.IsNotExist(err) {
++		if !os.IsNotExist(err) && !os.IsPermission(err) {
+ 			panic(err)
+ 		}
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/tc/tctl/package.nix b/pkgs/by-name/tc/tctl/package.nix
new file mode 100644
index 000000000000..a8b66731ba36
--- /dev/null
+++ b/pkgs/by-name/tc/tctl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "tctl";
+  version = "1.18.1";
+
+  src = fetchFromGitHub {
+    owner = "temporalio";
+    repo = "tctl";
+    rev = "v${version}";
+    hash = "sha256-LX4hyPme+mkNmPvrTHIT5Ow3QM8BTAB7MXSY1fa8tSk=";
+  };
+
+  vendorHash = "sha256-294lnUKnXNrN6fJ+98ub7LwsJ9aT+FzWCB3nryfAlCI=";
+
+  overrideModAttrs = old: {
+    # https://gitlab.com/cznic/libc/-/merge_requests/10
+    postBuild = ''
+      patch -p0 < ${./darwin-sandbox-fix.patch}
+    '';
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  excludedPackages = [ "./cmd/copyright" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tctl \
+      --bash <($out/bin/tctl completion bash) \
+      --zsh <($out/bin/tctl completion zsh)
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Command-line tool that you can use to interact with a Temporal Cluster";
+    homepage = "https://docs.temporal.io/docs/system-tools/tctl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "tctl";
+  };
+}
diff --git a/pkgs/by-name/te/temporal-cli/darwin-sandbox-fix.patch b/pkgs/by-name/te/temporal-cli/darwin-sandbox-fix.patch
new file mode 100644
index 000000000000..1e44470179ef
--- /dev/null
+++ b/pkgs/by-name/te/temporal-cli/darwin-sandbox-fix.patch
@@ -0,0 +1,20 @@
+--- vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
++++ vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
+@@ -696,7 +696,7 @@ func init() {
+ 	// Load protocols
+ 	data, err := ioutil.ReadFile("/etc/protocols")
+ 	if err != nil {
+-		if !os.IsNotExist(err) {
++		if !os.IsNotExist(err) && !os.IsPermission(err) {
+ 			panic(err)
+ 		}
+ 
+@@ -732,7 +732,7 @@ func init() {
+ 	// Load services
+ 	data, err = ioutil.ReadFile("/etc/services")
+ 	if err != nil {
+-		if !os.IsNotExist(err) {
++		if !os.IsNotExist(err) && !os.IsPermission(err) {
+ 			panic(err)
+ 		}
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
new file mode 100644
index 000000000000..cdc5cf1622ad
--- /dev/null
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "temporal-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "temporalio";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-y0C2z2iMMQSG5+xGngZ98+ixIgbvaQxPdAWuPbEbBAY=";
+  };
+
+  vendorHash = "sha256-zhGqDHdVGg7eGnw5L3eSyXKBTjp85ir5zrtf7HbXmC0=";
+
+  overrideModAttrs = old: {
+    # https://gitlab.com/cznic/libc/-/merge_requests/10
+    postBuild = ''
+      patch -p0 < ${./darwin-sandbox-fix.patch}
+    '';
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  excludedPackages = [
+    "./cmd/docgen"
+    "./tests"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/temporalio/cli/temporalcli.Version=${version}"
+  ];
+
+  # Tests fail with x86 on macOS Rosetta 2
+  doCheck = !(stdenv.isDarwin && stdenv.hostPlatform.isx86_64);
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd temporal \
+      --bash <($out/bin/temporal completion bash) \
+      --fish <($out/bin/temporal completion fish) \
+      --zsh <($out/bin/temporal completion zsh)
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Command-line interface for running Temporal Server and interacting with Workflows, Activities, Namespaces, and other parts of Temporal";
+    homepage = "https://docs.temporal.io/cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "temporal";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cba16c1aa9f..7b1036f9da04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33132,8 +33132,6 @@ with pkgs;
 
   temporal = callPackage ../applications/networking/cluster/temporal { };
 
-  temporal-cli = callPackage ../applications/networking/cluster/temporal-cli { };
-
   temporalite = callPackage ../applications/networking/cluster/temporalite { };
 
   tenacity = callPackage ../applications/audio/tenacity { };
