From: "Syed Sumairul Hasan" <sumairhasan99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jib-cli: init at 0.13.0
Date: Mon, 30 Jun 2025 09:40:18 +0000
Message-ID: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200/commits/bc2146534ec5d5deebee291e3f429418df612087
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Syed Sumairul Hasan <sumairhasan99@gmail.com>
---
 pkgs/by-name/ji/jib-cli/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ji/jib-cli/package.nix

diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
new file mode 100644
index 000000000000..1543764b567a
--- /dev/null
+++ b/pkgs/by-name/ji/jib-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  makeWrapper,
+  jre,
+  stripJavaArchivesHook,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jib-cli";
+  version = "0.13.0";
+
+  src = fetchzip {
+    url = "https://github.com/GoogleContainerTools/jib/releases/download/v${finalAttrs.version}-cli/jib-jre-${finalAttrs.version}.zip";
+    hash = "sha256-3/wKpwVHVBU86GJfR4YGM5ba8pOOfLL+fKU7zwwU+Qc=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  buildInputs = [ jre ];
+
+  dontBuild = true;
+  doInstallCheck = true;
+
+  versionCheckProgram = "${placeholder "out"}/bin/jib";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r lib $out/
+    jarPaths=$(find $out/lib -name '*.jar' | tr '\n' ':' | sed 's/:$//')
+    makeWrapper ${jre}/bin/java $out/bin/jib \
+      --add-flags "-cp \"$jarPaths\" com.google.cloud.tools.jib.cli.JibCli"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Container image builder for Java using Jib CLI";
+    homepage = "https://github.com/GoogleContainerTools/jib";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      sxmair
+    ];
+    mainProgram = "jib";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
