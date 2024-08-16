From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanta-agent: init at 2.9.0
Date: Fri, 16 Aug 2024 14:41:23 +0000
Message-ID: <335132.patch.47699c431d25@nixpkgs.nixlore.dev>
In-Reply-To: <335132@nixpkgs.nixlore.dev>
References: <335132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335132/commits/47699c431d2511d2f10b005f9335f6a846a6f983
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanta-agent/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/va/vanta-agent/package.nix

diff --git a/pkgs/by-name/va/vanta-agent/package.nix b/pkgs/by-name/va/vanta-agent/package.nix
new file mode 100644
index 000000000000..6d28c22436b3
--- /dev/null
+++ b/pkgs/by-name/va/vanta-agent/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+}:
+let
+  version = "2.9.0";
+in
+stdenv.mkDerivation {
+  pname = "vanta-agent";
+  inherit version;
+  src = fetchurl {
+    url = "https://vanta-agent-repo.s3.amazonaws.com/targets/versions/${version}/vanta-amd64.deb";
+    hash = "sha256-oTiILQNXcO3rPmXdLhueQw+h2psqMUcw+UmXaU70UYs=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg-deb -x $src .
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # binaries + certificate
+    mkdir -p $out
+    cp -r var $out/
+
+    # systemd service
+    mkdir -p $out/lib
+    cp -r usr/lib/systemd $out/lib
+
+    # mainProgram
+    mkdir -p $out/bin
+    cp -r var/vanta/vanta-cli $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Vanta Agent";
+    homepage = "https://vanta.com";
+    maintainers = with lib.maintainers; [ matdibu ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "vanta-cli";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
