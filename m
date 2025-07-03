From: "Cameron Mora" <scoutmorag@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copybara: init at 0-unstable-2025-05-01
Date: Thu, 03 Jul 2025 21:34:05 +0000
Message-ID: <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
In-Reply-To: <422226@nixpkgs.nixlore.dev>
References: <422226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422226/commits/745ca03c2dd9d662bd1fec8c00d3a4f804ea6deb
X-GitHub-Login: cameroncuttingedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copybara: init at 0-unstable-2025-05-01
---
 pkgs/by-name/co/copybara/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/co/copybara/package.nix

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
new file mode 100644
index 000000000000..0982dc097d47
--- /dev/null
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jdk21,
+  makeWrapper,
+  git,
+  gnused,
+  gnugrep,
+  gawk,
+  which,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "copybara";
+  version = "20250501";
+
+  src = fetchurl {
+    url = "https://github.com/google/copybara/releases/download/v${finalAttrs.version}/copybara_deploy.jar";
+    hash = "sha256-a6ONq8mvSCLEAhdGdOCQWxnsflphZBkRt9K/U/ZF7IA=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    jdk21
+  ];
+
+  runtimeDeps = [
+    git
+    gnused
+    gnugrep
+    gawk
+    which
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/java
+    cp $src $out/share/java/copybara.jar
+
+    mkdir -p $out/bin
+    makeWrapper ${jdk21}/bin/java $out/bin/copybara \
+      --add-flags "-jar $out/share/java/copybara.jar" \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for transforming and moving code between repositories";
+    longDescription = ''
+      Copybara is a tool used internally at Google for transforming and moving
+      code between repositories. It allows you to maintain code in multiple
+      repositories while keeping them in sync through transformations.
+
+      Common use cases include:
+      - Importing sections of code from a confidential repository to a public repository
+      - Importing code from a public repository to a confidential repository
+      - Moving changes between authoritative and non-authoritative repositories
+    '';
+    homepage = "https://github.com/google/copybara";
+    changelog = "https://github.com/google/copybara/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cameroncuttingedge ];
+    platforms = lib.platforms.all;
+    mainProgram = "copybara";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
