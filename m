From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] syft: migrate to `by-name` overlay
Date: Sun, 28 Apr 2024 06:58:27 +0000
Message-ID: <307415.patch.a65f72879252@nixpkgs.nixlore.dev>
In-Reply-To: <307415@nixpkgs.nixlore.dev>
References: <307415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307415/commits/a65f7287925203002232dfcbca6c937253834e44
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix  | 91 +++++++++++++++++++++++++++++++
 pkgs/tools/admin/syft/default.nix | 91 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 91 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/sy/syft/package.nix
 delete mode 100644 pkgs/tools/admin/syft/default.nix

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
new file mode 100644
index 000000000000..3c9da505b607
--- /dev/null
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "syft";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "anchore";
+    repo = "syft";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9U1PBLAj4oWKyUWrBbrlqM4MldYlYN20W5VAWxQ9nq4=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      # 0000-00-00T00:00:00Z
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+  # hash mismatch with darwin
+  proxyVendor = true;
+
+  vendorHash = "sha256-UuQpO6iZN3ITQLj4xccEmxpmgfKSTigImlTPSvPgFyM=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/syft" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.gitDescription=v${version}"
+    "-X=main.gitTreeState=clean"
+  ];
+
+  preBuild = ''
+    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
+    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  # tests require a running docker instance
+  doCheck = false;
+
+  postInstall = ''
+    # avoid update checks when generating completions
+    export SYFT_CHECK_FOR_APP_UPDATE=false
+
+    installShellCompletion --cmd syft \
+      --bash <($out/bin/syft completion bash) \
+      --fish <($out/bin/syft completion fish) \
+      --zsh <($out/bin/syft completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export SYFT_CHECK_FOR_APP_UPDATE=false
+    $out/bin/syft --help
+    $out/bin/syft version | grep "${version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "CLI tool and library for generating a Software Bill of Materials from container images and filesystems";
+    homepage = "https://github.com/anchore/syft";
+    changelog = "https://github.com/anchore/syft/releases/tag/v${version}";
+    longDescription = ''
+      A CLI tool and Go library for generating a Software Bill of Materials
+      (SBOM) from container images and filesystems. Exceptional for
+      vulnerability detection when used with a scanner tool like Grype.
+    '';
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [
+      developer-guy
+      jk
+      kashw2
+    ];
+    mainProgram = "syft";
+  };
+}
diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
deleted file mode 100644
index 3c9da505b607..000000000000
--- a/pkgs/tools/admin/syft/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "syft";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "anchore";
-    repo = "syft";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-9U1PBLAj4oWKyUWrBbrlqM4MldYlYN20W5VAWxQ9nq4=";
-    # populate values that require us to use git. By doing this in postFetch we
-    # can delete .git afterwards and maintain better reproducibility of the src.
-    leaveDotGit = true;
-    postFetch = ''
-      cd "$out"
-      git rev-parse HEAD > $out/COMMIT
-      # 0000-00-00T00:00:00Z
-      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
-  };
-  # hash mismatch with darwin
-  proxyVendor = true;
-
-  vendorHash = "sha256-UuQpO6iZN3ITQLj4xccEmxpmgfKSTigImlTPSvPgFyM=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  subPackages = [ "cmd/syft" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.version=${version}"
-    "-X=main.gitDescription=v${version}"
-    "-X=main.gitTreeState=clean"
-  ];
-
-  preBuild = ''
-    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE_EPOCH)"
-  '';
-
-  # tests require a running docker instance
-  doCheck = false;
-
-  postInstall = ''
-    # avoid update checks when generating completions
-    export SYFT_CHECK_FOR_APP_UPDATE=false
-
-    installShellCompletion --cmd syft \
-      --bash <($out/bin/syft completion bash) \
-      --fish <($out/bin/syft completion fish) \
-      --zsh <($out/bin/syft completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    export SYFT_CHECK_FOR_APP_UPDATE=false
-    $out/bin/syft --help
-    $out/bin/syft version | grep "${version}"
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    description = "CLI tool and library for generating a Software Bill of Materials from container images and filesystems";
-    homepage = "https://github.com/anchore/syft";
-    changelog = "https://github.com/anchore/syft/releases/tag/v${version}";
-    longDescription = ''
-      A CLI tool and Go library for generating a Software Bill of Materials
-      (SBOM) from container images and filesystems. Exceptional for
-      vulnerability detection when used with a scanner tool like Grype.
-    '';
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [
-      developer-guy
-      jk
-      kashw2
-    ];
-    mainProgram = "syft";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2919ffb00538..3657826d24e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13478,8 +13478,6 @@ with pkgs;
 
   systrayhelper = callPackage ../tools/misc/systrayhelper { };
 
-  syft = callPackage ../tools/admin/syft { };
-
   Sylk = callPackage ../applications/networking/Sylk { };
 
   privoxy = callPackage ../tools/networking/privoxy {
