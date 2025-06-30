From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] apko: move to pkgs/by-name
Date: Mon, 30 Jun 2025 16:02:07 +0000
Message-ID: <421282.patch.74644e8e6717@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282/commits/74644e8e67175b630f1261c85e73cba9d7666287
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apko/package.nix        | 89 +++++++++++++++++++++++++
 pkgs/development/tools/apko/default.nix | 89 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 90 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ap/apko/package.nix
 delete mode 100644 pkgs/development/tools/apko/default.nix

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
new file mode 100644
index 000000000000..4b9cb5946964
--- /dev/null
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "apko";
+  version = "0.27.9";
+
+  src = fetchFromGitHub {
+    owner = "chainguard-dev";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-ET/jzQ8sGQrxn9+3z6gOk57XTj9w9lJnwBK7c2n4s10=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      # '0000-00-00T00:00:00Z'
+      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+  vendorHash = "sha256-zZwEdHZOPNCLpOgdV23ewOQhAkob8bcasUopwzXLtGk=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X sigs.k8s.io/release-utils/version.gitVersion=v${version}"
+    "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
+  ];
+
+  # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
+    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  preCheck = ''
+    # some tests require a writable HOME
+    export HOME=$(mktemp -d)
+
+    # some test data include SOURCE_DATE_EPOCH (which is different from our default)
+    # and the default version info which we get by unsetting our ldflags
+    export SOURCE_DATE_EPOCH=0
+    ldflags=
+  '';
+
+  checkFlags = [
+    # requires networking (apk.chainreg.biz)
+    "-skip=TestInitDB_ChainguardDiscovery"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd apko \
+      --bash <($out/bin/apko completion bash) \
+      --fish <($out/bin/apko completion fish) \
+      --zsh <($out/bin/apko completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/apko --help
+    $out/bin/apko version 2>&1 | grep "v${version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://apko.dev/";
+    changelog = "https://github.com/chainguard-dev/apko/blob/main/NEWS.md";
+    description = "Build OCI images using APK directly without Dockerfile";
+    mainProgram = "apko";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      jk
+      developer-guy
+      emilylange
+    ];
+  };
+}
diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
deleted file mode 100644
index 4b9cb5946964..000000000000
--- a/pkgs/development/tools/apko/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "apko";
-  version = "0.27.9";
-
-  src = fetchFromGitHub {
-    owner = "chainguard-dev";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-ET/jzQ8sGQrxn9+3z6gOk57XTj9w9lJnwBK7c2n4s10=";
-    # populate values that require us to use git. By doing this in postFetch we
-    # can delete .git afterwards and maintain better reproducibility of the src.
-    leaveDotGit = true;
-    postFetch = ''
-      cd "$out"
-      git rev-parse HEAD > $out/COMMIT
-      # '0000-00-00T00:00:00Z'
-      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
-  };
-  vendorHash = "sha256-zZwEdHZOPNCLpOgdV23ewOQhAkob8bcasUopwzXLtGk=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X sigs.k8s.io/release-utils/version.gitVersion=v${version}"
-    "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
-  ];
-
-  # ldflags based on metadata from git and source
-  preBuild = ''
-    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
-  '';
-
-  preCheck = ''
-    # some tests require a writable HOME
-    export HOME=$(mktemp -d)
-
-    # some test data include SOURCE_DATE_EPOCH (which is different from our default)
-    # and the default version info which we get by unsetting our ldflags
-    export SOURCE_DATE_EPOCH=0
-    ldflags=
-  '';
-
-  checkFlags = [
-    # requires networking (apk.chainreg.biz)
-    "-skip=TestInitDB_ChainguardDiscovery"
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd apko \
-      --bash <($out/bin/apko completion bash) \
-      --fish <($out/bin/apko completion fish) \
-      --zsh <($out/bin/apko completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/apko --help
-    $out/bin/apko version 2>&1 | grep "v${version}"
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://apko.dev/";
-    changelog = "https://github.com/chainguard-dev/apko/blob/main/NEWS.md";
-    description = "Build OCI images using APK directly without Dockerfile";
-    mainProgram = "apko";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      jk
-      developer-guy
-      emilylange
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..2e125524d1f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -306,7 +306,7 @@ with pkgs;
 
   cve = with python3Packages; toPythonApplication cvelib;
 
-  apko = callPackage ../development/tools/apko {
+  apko = callPackage ../by-name/ap/apko/package.nix {
     buildGoModule = buildGo123Module;
   };
 
