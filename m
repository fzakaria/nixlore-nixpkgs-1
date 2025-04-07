From: "Deathraymind" <deathraymind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] adbforwarder: init at 1.4.0
Date: Mon, 07 Apr 2025 09:44:59 +0000
Message-ID: <396783.patch.758de9d967c9@nixpkgs.nixlore.dev>
In-Reply-To: <396783@nixpkgs.nixlore.dev>
References: <396783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396783/commits/758de9d967c9195aa9232e4f05103895912a4d5d
X-GitHub-Login: Deathraymind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adbforwarder/package.nix | 82 ++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ad/adbforwarder/package.nix

diff --git a/pkgs/by-name/ad/adbforwarder/package.nix b/pkgs/by-name/ad/adbforwarder/package.nix
new file mode 100644
index 000000000000..799a1a11dc33
--- /dev/null
+++ b/pkgs/by-name/ad/adbforwarder/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  dotnet-runtime,
+  autoPatchelfHook,
+  zlib,
+  gcc-unwrapped,
+  lttng-ust,
+  icu,
+  openssl,
+  android-tools,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "adbforwarder";
+  version = "1.4";
+
+  src = fetchzip {
+    url = "https://github.com/alvr-org/ADBForwarder/releases/download/v${version}/ADBForwarder-linux-x64.zip";
+    sha256 = "sha256-ECyaeFJbFceTDvKJLvdHC+ZJpugUN5k4p5IQbiNeZrk=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    dotnet-runtime
+    zlib
+    gcc-unwrapped
+    lttng-ust
+    icu
+    openssl
+    android-tools
+  ];
+
+  propagatedBuildInputs = [
+    icu
+    android-tools
+  ];
+
+  # Instruct autoPatchelfHook to ignore missing liblttng-ust.so.0.
+  autoPatchelfIgnoreMissingDeps = [ "liblttng-ust.so.0" ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/${pname}
+    cp -r source/* $out/share/${pname}/
+    chmod +x $out/share/${pname}/ADBForwarder
+
+    # Create the platform-tools directory that the app expects
+    mkdir -p $out/share/${pname}/adb/platform-tools
+
+    # Link the system adb into the expected location
+    ln -sf ${android-tools}/bin/adb $out/share/${pname}/adb/platform-tools/adb
+
+    # Create a wrapper script in $out/bin which will be in PATH
+    makeWrapper $out/share/${pname}/ADBForwarder $out/bin/adbforwarder \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
+      --prefix PATH : ${lib.makeBinPath [ android-tools ]}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ADB Forwarder for ALVR (Air Light VR)";
+    longDescription = ''
+      ADB Forwarder is a tool for ALVR that handles ADB connections to Android
+      VR headsets.
+    '';
+    homepage = "https://github.com/alvr-org/ADBForwarder";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ deathraymind ];
+  };
+}
