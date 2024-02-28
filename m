From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pufferpanel: use fetchNpmDeps
Date: Wed, 28 Feb 2024 09:08:08 +0000
Message-ID: <292039.patch.b8a6c536cb0c@nixpkgs.nixlore.dev>
In-Reply-To: <292039@nixpkgs.nixlore.dev>
References: <292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292039/commits/b8a6c536cb0c0ac8203f09daa053067ef43c5a4d
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pufferpanel/bump-sha1cd.patch |  28 ++++
 .../pu/pufferpanel/disable-group-checks.patch |  34 +++++
 pkgs/by-name/pu/pufferpanel/package.nix       | 126 ++++++++++++++++++
 .../pu/pufferpanel/skip-network-tests.patch   |  61 +++++++++
 pkgs/servers/pufferpanel/bump-sha1cd.patch    |  28 ----
 pkgs/servers/pufferpanel/default.nix          | 106 ---------------
 .../pufferpanel/disable-group-checks.patch    |  34 -----
 .../pufferpanel/skip-network-tests.patch      |  61 ---------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 249 insertions(+), 231 deletions(-)
 create mode 100644 pkgs/by-name/pu/pufferpanel/bump-sha1cd.patch
 create mode 100644 pkgs/by-name/pu/pufferpanel/disable-group-checks.patch
 create mode 100644 pkgs/by-name/pu/pufferpanel/package.nix
 create mode 100644 pkgs/by-name/pu/pufferpanel/skip-network-tests.patch
 delete mode 100644 pkgs/servers/pufferpanel/bump-sha1cd.patch
 delete mode 100644 pkgs/servers/pufferpanel/default.nix
 delete mode 100644 pkgs/servers/pufferpanel/disable-group-checks.patch
 delete mode 100644 pkgs/servers/pufferpanel/skip-network-tests.patch

diff --git a/pkgs/by-name/pu/pufferpanel/bump-sha1cd.patch b/pkgs/by-name/pu/pufferpanel/bump-sha1cd.patch
new file mode 100644
index 000000000000..944d4adac5d7
--- /dev/null
+++ b/pkgs/by-name/pu/pufferpanel/bump-sha1cd.patch
@@ -0,0 +1,28 @@
+diff --git a/go.mod b/go.mod
+index 107660ef..8efd7ebf 100644
+--- a/go.mod
++++ b/go.mod
+@@ -128,7 +128,7 @@ require (
+ 	github.com/pelletier/go-toml v1.9.5 // indirect
+ 	github.com/pelletier/go-toml/v2 v2.0.6 // indirect
+ 	github.com/pierrec/lz4/v4 v4.1.2 // indirect
+-	github.com/pjbgf/sha1cd v0.2.0 // indirect
++	github.com/pjbgf/sha1cd v0.3.0 // indirect
+ 	github.com/pmezard/go-difflib v1.0.0 // indirect
+ 	github.com/robfig/cron/v3 v3.0.1 // indirect
+ 	github.com/rogpeppe/go-internal v1.9.0 // indirect
+diff --git a/go.sum b/go.sum
+index 021d3ab9..13592e36 100644
+--- a/go.sum
++++ b/go.sum
+@@ -485,8 +485,9 @@ github.com/pelletier/go-toml/v2 v2.0.6 h1:nrzqCb7j9cDFj2coyLNLaZuJTLjWjlaz6nvTvI
+ github.com/pelletier/go-toml/v2 v2.0.6/go.mod h1:eumQOmlWiOPt5WriQQqoM5y18pDHwha2N+QD+EUNTek=
+ github.com/pierrec/lz4/v4 v4.1.2 h1:qvY3YFXRQE/XB8MlLzJH7mSzBs74eA2gg52YTk6jUPM=
+ github.com/pierrec/lz4/v4 v4.1.2/go.mod h1:gZWDp/Ze/IJXGXf23ltt2EXimqmTUXEy0GFuRQyBid4=
+-github.com/pjbgf/sha1cd v0.2.0 h1:gIsJVwjbRviE4gydidGztxH1IlJQoYBcCrwG4Dz8wvM=
+ github.com/pjbgf/sha1cd v0.2.0/go.mod h1:HOK9QrgzdHpbc2Kzip0Q1yi3M2MFGPADtR6HjG65m5M=
++github.com/pjbgf/sha1cd v0.3.0 h1:4D5XXmUUBUl/xQ6IjCkEAbqXskkq/4O7LmGn0AqMDs4=
++github.com/pjbgf/sha1cd v0.3.0/go.mod h1:nZ1rrWOcGJ5uZgEEVL1VUM9iRQiZvWdbZjkKyFzPPsI=
+ github.com/pkg/browser v0.0.0-20210115035449-ce105d075bb4/go.mod h1:N6UoU20jOqggOuDwUaBQpluzLNDqif3kq9z2wpdYEfQ=
+ github.com/pkg/browser v0.0.0-20210911075715-681adbf594b8/go.mod h1:HKlIX3XHQyzLZPlr7++PzdhaXEj94dEiJgZDTsxEqUI=
+ github.com/pkg/diff v0.0.0-20210226163009-20ebb0f2a09e/go.mod h1:pJLUxLENpZxwdsKMEsNbx1VGcRFpLqf3715MtcvvzbA=
diff --git a/pkgs/by-name/pu/pufferpanel/disable-group-checks.patch b/pkgs/by-name/pu/pufferpanel/disable-group-checks.patch
new file mode 100644
index 000000000000..a3f0aa074b60
--- /dev/null
+++ b/pkgs/by-name/pu/pufferpanel/disable-group-checks.patch
@@ -0,0 +1,34 @@
+diff --git a/cmd/main.go b/cmd/main.go
+index f9af7038..099ff2e2 100644
+--- a/cmd/main.go
++++ b/cmd/main.go
+@@ -24,11 +24,6 @@ import (
+ )
+ 
+ func main() {
+-	if !pufferpanel.UserInGroup("pufferpanel") {
+-		fmt.Println("You do not have permission to use this command")
+-		return
+-	}
+-
+ 	defer logging.Close()
+ 
+ 	defer func() {
+diff --git a/cmd/user.go b/cmd/user.go
+index d4a27aaf..9bf21910 100644
+--- a/cmd/user.go
++++ b/cmd/user.go
+@@ -218,10 +218,9 @@ type userCreate struct {
+ }
+ 
+ func editUser(cmd *cobra.Command, args []string) {
+-	if !pufferpanel.UserInGroup() {
+-		fmt.Printf("You do not have permission to use this command")
+-		return
+-	}
++	// Keeping import to avoid merge conflicts with future updates in case
++	// PufferPanel starts using this import elsewhere in this file.
++	_ = pufferpanel.UserInGroup
+ 
+ 	db, err := database.GetConnection()
+ 	if err != nil {
diff --git a/pkgs/by-name/pu/pufferpanel/package.nix b/pkgs/by-name/pu/pufferpanel/package.nix
new file mode 100644
index 000000000000..268345a7c172
--- /dev/null
+++ b/pkgs/by-name/pu/pufferpanel/package.nix
@@ -0,0 +1,126 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, fetchNpmDeps
+, npmHooks
+, nodejs
+, go-swag
+, makeWrapper
+, nixosTests
+, testers
+, pufferpanel
+}:
+buildGoModule rec {
+  pname = "pufferpanel";
+  version = "2.6.9";
+
+  src = fetchFromGitHub {
+    owner = "PufferPanel";
+    repo = "PufferPanel";
+    rev = "v${version}";
+    hash = "sha256-+ZZUoqCiSbrkaeYrm9X8SuX0INsGFegQNwa3WjBvgHQ=";
+  };
+
+  patches = [
+    # Bump sha1cd package, otherwise i686-linux fails to build.
+    ./bump-sha1cd.patch
+
+    # Seems to be an anti-feature. Startup is the only place where user/group is
+    # hardcoded and checked.
+    #
+    # There is no technical reason PufferPanel cannot run as a different user,
+    # especially for simple commands like `pufferpanel version`.
+    ./disable-group-checks.patch
+
+    # Some tests do not have network requests stubbed :(
+    ./skip-network-tests.patch
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    npmHooks.npmConfigHook
+    nodejs
+    go-swag
+  ];
+
+  npmRoot = "client";
+  npmDeps = fetchNpmDeps {
+    src = "${src}/${npmRoot}";
+    hash = "sha256-oWFXtV/dxzHv3sfIi01l1lHE5tcJgpVq87XgS6Iy62g=";
+  };
+
+  vendorHash = "sha256-402ND99FpU+zNV1e5Th1+aZKok49cIEdpPPLLfNyL3E=";
+  proxyVendor = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pufferpanel/pufferpanel/v2.Hash=none"
+    "-X=github.com/pufferpanel/pufferpanel/v2.Version=${version}-nixpkgs"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    NODE_OPTIONS=--openssl-legacy-provider \
+      npm -C "$npmRoot" run build
+
+    # Generate code for Swagger documentation endpoints (see web/swagger/docs.go).
+    # Note that GOROOT embedded in go-swag is empty by default since it is built
+    # with -trimpath (see https://go.dev/cl/399214). It looks like go-swag skips
+    # file paths that start with $GOROOT, thus all files when it is empty.
+    GOROOT=$(go env GOROOT) \
+      swag init \
+      --output web/swagger \
+      --generalInfo web/loader.go
+
+    go build -x \
+      -ldflags="''${ldflags[*]}" \
+      -o=pufferpanel \
+      github.com/pufferpanel/pufferpanel/v2/cmd
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    go test -v github.com/pufferpanel/pufferpanel/v2/...
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Set up directory structure similar to the official PufferPanel releases.
+    mkdir -p $out/share/pufferpanel
+    mv pufferpanel $out/share/pufferpanel/pufferpanel
+    mv client/dist $out/share/pufferpanel/www
+    cp -r $src/assets/email $out/share/pufferpanel/email
+    cp web/swagger/swagger.{json,yaml} $out/share/pufferpanel
+
+    # Wrap the binary with the path to the external files, but allow setting
+    # custom paths if needed.
+    makeWrapper $out/share/pufferpanel/pufferpanel $out/bin/pufferpanel \
+      --set-default GIN_MODE release \
+      --set-default PUFFER_PANEL_EMAIL_TEMPLATES $out/share/pufferpanel/email/emails.json \
+      --set-default PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) pufferpanel;
+    version = testers.testVersion {
+      package = pufferpanel;
+      command = "${pname} version";
+    };
+  };
+
+  meta = with lib; {
+    description = "A free, open source game management panel";
+    homepage = "https://pufferpanel.com";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ ckie tie ];
+    mainProgram = "pufferpanel";
+  };
+}
diff --git a/pkgs/by-name/pu/pufferpanel/skip-network-tests.patch b/pkgs/by-name/pu/pufferpanel/skip-network-tests.patch
new file mode 100644
index 000000000000..b2bddd191d0b
--- /dev/null
+++ b/pkgs/by-name/pu/pufferpanel/skip-network-tests.patch
@@ -0,0 +1,61 @@
+diff --git a/operations/javadl/javadl_test.go b/operations/javadl/javadl_test.go
+index 3938a58c..a51e2f4a 100644
+--- a/operations/javadl/javadl_test.go
++++ b/operations/javadl/javadl_test.go
+@@ -22,6 +22,8 @@ import (
+ )
+ 
+ func Test_downloadJava(t *testing.T) {
++	t.Skip("requires network access")
++
+ 	tests := []struct {
+ 		name    string
+ 		wantErr bool
+diff --git a/operations/spongedl/spongedl_test.go b/operations/spongedl/spongedl_test.go
+index efb1665c..1b93be8c 100644
+--- a/operations/spongedl/spongedl_test.go
++++ b/operations/spongedl/spongedl_test.go
+@@ -5,6 +5,8 @@ import (
+ )
+ 
+ func TestSpongeDl_Run(t *testing.T) {
++	t.Skip("requires network access")
++
+ 	type fields struct {
+ 		Recommended      bool
+ 		SpongeType       string
+diff --git a/operations/steamgamedl/dl_test.go b/operations/steamgamedl/dl_test.go
+index f4df4bf3..f7cd9681 100644
+--- a/operations/steamgamedl/dl_test.go
++++ b/operations/steamgamedl/dl_test.go
+@@ -19,6 +19,8 @@ import (
+ )
+ 
+ func Test_downloadSteamcmd(t *testing.T) {
++	t.Skip("requires network access")
++
+ 	tests := []struct {
+ 		name    string
+ 		wantErr bool
+diff --git a/services/templates_test.go b/services/templates_test.go
+index 5305dbc0..127efc54 100644
+--- a/services/templates_test.go
++++ b/services/templates_test.go
+@@ -9,6 +9,8 @@ import (
+ )
+ 
+ func TestTemplate_GetImportableTemplates(t1 *testing.T) {
++	t1.Skip("requires network access")
++
+ 	t1.Run("GetImportableTemplates", func(t1 *testing.T) {
+ 		t := &Template{}
+ 
+@@ -26,6 +28,8 @@ func TestTemplate_GetImportableTemplates(t1 *testing.T) {
+ }
+ 
+ func TestTemplate_ImportTemplates(t1 *testing.T) {
++	t1.Skip("requires network access")
++
+ 	t1.Run("GetImportableTemplates", func(t1 *testing.T) {
+ 		db := prepareDatabase(t1)
+ 		if t1.Failed() {
diff --git a/pkgs/servers/pufferpanel/bump-sha1cd.patch b/pkgs/servers/pufferpanel/bump-sha1cd.patch
deleted file mode 100644
index 944d4adac5d7..000000000000
--- a/pkgs/servers/pufferpanel/bump-sha1cd.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 107660ef..8efd7ebf 100644
---- a/go.mod
-+++ b/go.mod
-@@ -128,7 +128,7 @@ require (
- 	github.com/pelletier/go-toml v1.9.5 // indirect
- 	github.com/pelletier/go-toml/v2 v2.0.6 // indirect
- 	github.com/pierrec/lz4/v4 v4.1.2 // indirect
--	github.com/pjbgf/sha1cd v0.2.0 // indirect
-+	github.com/pjbgf/sha1cd v0.3.0 // indirect
- 	github.com/pmezard/go-difflib v1.0.0 // indirect
- 	github.com/robfig/cron/v3 v3.0.1 // indirect
- 	github.com/rogpeppe/go-internal v1.9.0 // indirect
-diff --git a/go.sum b/go.sum
-index 021d3ab9..13592e36 100644
---- a/go.sum
-+++ b/go.sum
-@@ -485,8 +485,9 @@ github.com/pelletier/go-toml/v2 v2.0.6 h1:nrzqCb7j9cDFj2coyLNLaZuJTLjWjlaz6nvTvI
- github.com/pelletier/go-toml/v2 v2.0.6/go.mod h1:eumQOmlWiOPt5WriQQqoM5y18pDHwha2N+QD+EUNTek=
- github.com/pierrec/lz4/v4 v4.1.2 h1:qvY3YFXRQE/XB8MlLzJH7mSzBs74eA2gg52YTk6jUPM=
- github.com/pierrec/lz4/v4 v4.1.2/go.mod h1:gZWDp/Ze/IJXGXf23ltt2EXimqmTUXEy0GFuRQyBid4=
--github.com/pjbgf/sha1cd v0.2.0 h1:gIsJVwjbRviE4gydidGztxH1IlJQoYBcCrwG4Dz8wvM=
- github.com/pjbgf/sha1cd v0.2.0/go.mod h1:HOK9QrgzdHpbc2Kzip0Q1yi3M2MFGPADtR6HjG65m5M=
-+github.com/pjbgf/sha1cd v0.3.0 h1:4D5XXmUUBUl/xQ6IjCkEAbqXskkq/4O7LmGn0AqMDs4=
-+github.com/pjbgf/sha1cd v0.3.0/go.mod h1:nZ1rrWOcGJ5uZgEEVL1VUM9iRQiZvWdbZjkKyFzPPsI=
- github.com/pkg/browser v0.0.0-20210115035449-ce105d075bb4/go.mod h1:N6UoU20jOqggOuDwUaBQpluzLNDqif3kq9z2wpdYEfQ=
- github.com/pkg/browser v0.0.0-20210911075715-681adbf594b8/go.mod h1:HKlIX3XHQyzLZPlr7++PzdhaXEj94dEiJgZDTsxEqUI=
- github.com/pkg/diff v0.0.0-20210226163009-20ebb0f2a09e/go.mod h1:pJLUxLENpZxwdsKMEsNbx1VGcRFpLqf3715MtcvvzbA=
diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
deleted file mode 100644
index 2f56068df252..000000000000
--- a/pkgs/servers/pufferpanel/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, buildNpmPackage
-, makeWrapper
-, go-swag
-, nixosTests
-, testers
-, pufferpanel
-}:
-
-buildGoModule rec {
-  pname = "pufferpanel";
-  version = "2.6.9";
-
-  src = fetchFromGitHub {
-    owner = "PufferPanel";
-    repo = "PufferPanel";
-    rev = "v${version}";
-    hash = "sha256-+ZZUoqCiSbrkaeYrm9X8SuX0INsGFegQNwa3WjBvgHQ=";
-  };
-
-  patches = [
-    # Bump sha1cd package, otherwise i686-linux fails to build.
-    ./bump-sha1cd.patch
-
-    # Seems to be an anti-feature. Startup is the only place where user/group is
-    # hardcoded and checked.
-    #
-    # There is no technical reason PufferPanel cannot run as a different user,
-    # especially for simple commands like `pufferpanel version`.
-    ./disable-group-checks.patch
-
-    # Some tests do not have network requests stubbed :(
-    ./skip-network-tests.patch
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/pufferpanel/pufferpanel/v2.Hash=none"
-    "-X=github.com/pufferpanel/pufferpanel/v2.Version=${version}-nixpkgs"
-  ];
-
-  frontend = buildNpmPackage {
-    pname = "pufferpanel-frontend";
-    inherit version;
-
-    src = "${src}/client";
-
-    npmDepsHash = "sha256-oWFXtV/dxzHv3sfIi01l1lHE5tcJgpVq87XgS6Iy62g=";
-
-    NODE_OPTIONS = "--openssl-legacy-provider";
-    npmBuildFlags = [ "--" "--dest=${placeholder "out"}" ];
-    dontNpmInstall = true;
-  };
-
-  nativeBuildInputs = [ makeWrapper go-swag ];
-
-  vendorHash = "sha256-402ND99FpU+zNV1e5Th1+aZKok49cIEdpPPLLfNyL3E=";
-  proxyVendor = true;
-
-  # Generate code for Swagger documentation endpoints (see web/swagger/docs.go).
-  # Note that GOROOT embedded in go-swag is empty by default since it is built
-  # with -trimpath (see https://go.dev/cl/399214). It looks like go-swag skips
-  # file paths that start with $GOROOT, thus all files when it is empty.
-  preBuild = ''
-    GOROOT=''${GOROOT-$(go env GOROOT)} swag init --output web/swagger --generalInfo web/loader.go
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    # Set up directory structure similar to the official PufferPanel releases.
-    mkdir -p $out/share/pufferpanel
-    cp "$GOPATH"/bin/cmd $out/share/pufferpanel/pufferpanel
-    cp -r $frontend $out/share/pufferpanel/www
-    cp -r $src/assets/email $out/share/pufferpanel/email
-    cp web/swagger/swagger.{json,yaml} $out/share/pufferpanel
-
-    # Wrap the binary with the path to the external files, but allow setting
-    # custom paths if needed.
-    makeWrapper $out/share/pufferpanel/pufferpanel $out/bin/pufferpanel \
-      --set-default GIN_MODE release \
-      --set-default PUFFER_PANEL_EMAIL_TEMPLATES $out/share/pufferpanel/email/emails.json \
-      --set-default PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) pufferpanel;
-    version = testers.testVersion {
-      package = pufferpanel;
-      command = "${pname} version";
-    };
-  };
-
-  meta = with lib; {
-    description = "A free, open source game management panel";
-    homepage = "https://www.pufferpanel.com/";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ ckie tie ];
-    mainProgram = "pufferpanel";
-  };
-}
diff --git a/pkgs/servers/pufferpanel/disable-group-checks.patch b/pkgs/servers/pufferpanel/disable-group-checks.patch
deleted file mode 100644
index a3f0aa074b60..000000000000
--- a/pkgs/servers/pufferpanel/disable-group-checks.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/cmd/main.go b/cmd/main.go
-index f9af7038..099ff2e2 100644
---- a/cmd/main.go
-+++ b/cmd/main.go
-@@ -24,11 +24,6 @@ import (
- )
- 
- func main() {
--	if !pufferpanel.UserInGroup("pufferpanel") {
--		fmt.Println("You do not have permission to use this command")
--		return
--	}
--
- 	defer logging.Close()
- 
- 	defer func() {
-diff --git a/cmd/user.go b/cmd/user.go
-index d4a27aaf..9bf21910 100644
---- a/cmd/user.go
-+++ b/cmd/user.go
-@@ -218,10 +218,9 @@ type userCreate struct {
- }
- 
- func editUser(cmd *cobra.Command, args []string) {
--	if !pufferpanel.UserInGroup() {
--		fmt.Printf("You do not have permission to use this command")
--		return
--	}
-+	// Keeping import to avoid merge conflicts with future updates in case
-+	// PufferPanel starts using this import elsewhere in this file.
-+	_ = pufferpanel.UserInGroup
- 
- 	db, err := database.GetConnection()
- 	if err != nil {
diff --git a/pkgs/servers/pufferpanel/skip-network-tests.patch b/pkgs/servers/pufferpanel/skip-network-tests.patch
deleted file mode 100644
index b2bddd191d0b..000000000000
--- a/pkgs/servers/pufferpanel/skip-network-tests.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/operations/javadl/javadl_test.go b/operations/javadl/javadl_test.go
-index 3938a58c..a51e2f4a 100644
---- a/operations/javadl/javadl_test.go
-+++ b/operations/javadl/javadl_test.go
-@@ -22,6 +22,8 @@ import (
- )
- 
- func Test_downloadJava(t *testing.T) {
-+	t.Skip("requires network access")
-+
- 	tests := []struct {
- 		name    string
- 		wantErr bool
-diff --git a/operations/spongedl/spongedl_test.go b/operations/spongedl/spongedl_test.go
-index efb1665c..1b93be8c 100644
---- a/operations/spongedl/spongedl_test.go
-+++ b/operations/spongedl/spongedl_test.go
-@@ -5,6 +5,8 @@ import (
- )
- 
- func TestSpongeDl_Run(t *testing.T) {
-+	t.Skip("requires network access")
-+
- 	type fields struct {
- 		Recommended      bool
- 		SpongeType       string
-diff --git a/operations/steamgamedl/dl_test.go b/operations/steamgamedl/dl_test.go
-index f4df4bf3..f7cd9681 100644
---- a/operations/steamgamedl/dl_test.go
-+++ b/operations/steamgamedl/dl_test.go
-@@ -19,6 +19,8 @@ import (
- )
- 
- func Test_downloadSteamcmd(t *testing.T) {
-+	t.Skip("requires network access")
-+
- 	tests := []struct {
- 		name    string
- 		wantErr bool
-diff --git a/services/templates_test.go b/services/templates_test.go
-index 5305dbc0..127efc54 100644
---- a/services/templates_test.go
-+++ b/services/templates_test.go
-@@ -9,6 +9,8 @@ import (
- )
- 
- func TestTemplate_GetImportableTemplates(t1 *testing.T) {
-+	t1.Skip("requires network access")
-+
- 	t1.Run("GetImportableTemplates", func(t1 *testing.T) {
- 		t := &Template{}
- 
-@@ -26,6 +28,8 @@ func TestTemplate_GetImportableTemplates(t1 *testing.T) {
- }
- 
- func TestTemplate_ImportTemplates(t1 *testing.T) {
-+	t1.Skip("requires network access")
-+
- 	t1.Run("GetImportableTemplates", func(t1 *testing.T) {
- 		db := prepareDatabase(t1)
- 		if t1.Failed() {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8a5bb73d67b..430d135ac143 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24375,8 +24375,6 @@ with pkgs;
 
   pstreams = callPackage ../development/libraries/pstreams { };
 
-  pufferpanel = callPackage ../servers/pufferpanel { };
-
   pugixml = callPackage ../development/libraries/pugixml { };
 
   pylode = callPackage ../misc/pylode { };
