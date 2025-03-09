From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vexctl: 0.1.0 -> 0.3.0
Date: Sun, 09 Mar 2025 21:19:50 +0000
Message-ID: <388536.patch.0f8f5d94e4fc@nixpkgs.nixlore.dev>
In-Reply-To: <388536@nixpkgs.nixlore.dev>
References: <388536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388536/commits/0f8f5d94e4fcb5d7d23c12715ee1cb2bfe3927b3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vexctl/package.nix | 38 +++++++++++++-----------------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ve/vexctl/package.nix b/pkgs/by-name/ve/vexctl/package.nix
index a20cbca28007..60593041106b 100644
--- a/pkgs/by-name/ve/vexctl/package.nix
+++ b/pkgs/by-name/ve/vexctl/package.nix
@@ -3,17 +3,18 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "vexctl";
-  version = "0.1.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
-    owner = "chainguard-dev";
-    repo = "vex";
-    rev = "v${version}";
-    hash = "sha256-f5UVX6x4DwjlcgMAv0GuKBH9UUzFhQ8pW8l+9pc7RQ4=";
+    owner = "openvex";
+    repo = "vexctl";
+    tag = "v${version}";
+    hash = "sha256-rJK9OTaEF0PU12m7voMUHPHI2/Je7wh6w2Zr1Ug8+1w=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -25,7 +26,8 @@ buildGoModule rec {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-GZIssLLPg2dF7xsvsYn2MKYunMCpGbNA+6qCYBW++vk=";
+
+  vendorHash = "sha256-YVMg9tjwJmrqxB2GmVuLkzsGXGlpp5gmZZTmv+PGWPc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -42,10 +44,6 @@ buildGoModule rec {
     ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
   '';
 
-  postBuild = ''
-    mv $GOPATH/bin/vex{,ctl}
-  '';
-
   postInstall = ''
     installShellCompletion --cmd vexctl \
       --bash <($out/bin/vexctl completion bash) \
@@ -54,18 +52,16 @@ buildGoModule rec {
   '';
 
   doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/vexctl --help
-    $out/bin/vexctl version 2>&1 | grep "v${version}"
-    runHook postInstallCheck
-  '';
 
-  meta = with lib; {
-    homepage = "https://github.com/chainguard-dev/vex/";
-    description = "Tool to attest VEX impact statements";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    homepage = "https://github.com/openvex/vexctl";
+    description = "Tool to create, transform and attest VEX metadata";
     mainProgram = "vexctl";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ jk ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jk ];
   };
 }
