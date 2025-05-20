From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defold-gdc: init at 1.10.1
Date: Tue, 20 May 2025 09:01:33 +0000
Message-ID: <409001.patch.e8df9c4db4a3@nixpkgs.nixlore.dev>
In-Reply-To: <409001@nixpkgs.nixlore.dev>
References: <409001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409001/commits/e8df9c4db4a3626fbfe5908916e2263a655b68cd
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold-gdc/package.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/de/defold-gdc/package.nix

diff --git a/pkgs/by-name/de/defold-gdc/package.nix b/pkgs/by-name/de/defold-gdc/package.nix
new file mode 100644
index 000000000000..0d2c79c4a353
--- /dev/null
+++ b/pkgs/by-name/de/defold-gdc/package.nix
@@ -0,0 +1,64 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  makeWrapper,
+  stdenv,
+  writeScript,
+  libGL,
+  libGLU,
+  libX11,
+  libXext,
+  libXi,
+}:
+stdenv.mkDerivation rec {
+  pname = "defold-gdc";
+  version = "1.10.1";
+
+  src = fetchurl {
+    url = "https://github.com/defold/defold/releases/download/${version}/gdc-linux";
+    hash = "sha256-s67CLYoeU11ws2Mr5SjKbVhxkCLNUCA6qONU/nbuQZA=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libXext
+    libX11
+    libXi
+    libGL
+    libGLU
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -m 755 -D $src $out/bin/defold-gdc
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq nix-update
+      version=$(curl -s https://d.defold.com/editor-alpha/info.json | jq -r .version)
+      nix-update defold-gdc --version "$version"
+    '';
+  };
+
+  meta = {
+    description = "Defold gamepad calibration tool";
+    homepage = "https://defold.com/";
+    license = lib.licenses.free;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "defold-gdc";
+  };
+}
