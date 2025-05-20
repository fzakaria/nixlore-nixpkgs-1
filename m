From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defold-bob: init at 1.10.1
Date: Tue, 20 May 2025 08:40:55 +0000
Message-ID: <408995.patch.e7fe6da18dae@nixpkgs.nixlore.dev>
In-Reply-To: <408995@nixpkgs.nixlore.dev>
References: <408995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408995/commits/e7fe6da18dae24c9994d2a41876a8b6d65991e34
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold-bob/package.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/de/defold-bob/package.nix

diff --git a/pkgs/by-name/de/defold-bob/package.nix b/pkgs/by-name/de/defold-bob/package.nix
new file mode 100644
index 000000000000..1657b4e1a209
--- /dev/null
+++ b/pkgs/by-name/de/defold-bob/package.nix
@@ -0,0 +1,58 @@
+{
+  fetchurl,
+  lib,
+  makeWrapper,
+  stdenv,
+  writeScript,
+  jdk21,
+  libXext,
+  libXtst,
+}:
+stdenv.mkDerivation rec {
+  pname = "defold-bob";
+  version = "1.10.1";
+
+  src = fetchurl {
+    url = "https://github.com/defold/defold/releases/download/${version}/bob.jar";
+    hash = "sha256-DlLfzQ+dztPJ1n/Nx1een8Z5h6SQK+cwegDeSW/tVI4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    jdk21
+    libXext
+    libXtst
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -m 444 -D $src $out/bob.jar
+    makeWrapper ${jdk21}/bin/java $out/bin/defold-bob \
+      --add-flags "-jar $out/bob.jar"
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq nix-update
+      version=$(curl -s https://d.defold.com/editor-alpha/info.json | jq -r .version)
+      nix-update defold-bob --version "$version"
+    '';
+  };
+
+  meta = {
+    description = "Bob is a command line tool for building Defold projects outside of the normal editor workflow.";
+    homepage = "https://defold.com/manuals/bob/";
+    license = lib.licenses.free;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "defold-bob";
+  };
+}
