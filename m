From: "Richard Annand" <richard@ohheyrj.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ps-remote-play: init at 8.0.0
Date: Sun, 18 May 2025 00:08:21 +0000
Message-ID: <408206.patch.50845475643b@nixpkgs.nixlore.dev>
In-Reply-To: <408206@nixpkgs.nixlore.dev>
References: <408206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408206/commits/50845475643bfa1a79d75672d3364cfb133ec459
X-GitHub-Login: ohheyrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps-remote-play/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps-remote-play/package.nix

diff --git a/pkgs/by-name/ps/ps-remote-play/package.nix b/pkgs/by-name/ps/ps-remote-play/package.nix
new file mode 100644
index 000000000000..438431789ca9
--- /dev/null
+++ b/pkgs/by-name/ps/ps-remote-play/package.nix
@@ -0,0 +1,44 @@
+{ stdenvNoCC, fetchurl, _7zz, cpio, xar, xcbuild, versionCheckHook, writeShellScript, lib }:
+
+stdenvNoCC.mkDerivation {
+  pname = "ps-remote-play";
+  version = "8.0.0";
+  src = fetchurl {
+    url = "https://remoteplay.dl.playstation.net/remoteplay/module/mac/RemotePlayInstaller.pkg";
+    sha256 = "sha256-+iyK9RcaFLqVlRZaHMGxxlMpxkGgCuP+zzW12xOjms4=";
+  };
+  buildInputs = [
+    _7zz
+    cpio
+    xar
+  ];
+  sourceRoot = ".";
+  unpackPhase = ''
+    runHook preUnpack
+    7zz x $src -o$TMPDIR
+    cd $TMPDIR
+    cat RemotePlay.pkg/Payload | gunzip -dc | cpio -i
+    runHook postUnpack
+    '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    mv RemotePlay.app $out/Applications
+    runHook postInstall
+    '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = writeShellScript "version-check" ''
+    ${xcbuild}/bin/PlistBuddy -c "Print :CFBundleShortVersionString" "$1"
+  '';
+  versionCheckProgramArg = [
+    "${placeholder "out"}/Applications/RemotePlay.app/Contents/Info.plist"
+  ];
+  doInstallCheck = true;
+  meta = with lib; {
+    homepage = "https://remoteplay.dl.playstation.net/remoteplay/lang/gb/";
+    maintainers = [ maintainers.ohheyrj ];
+    description = "PS Remote Play is a free app that lets you stream and play your PS5 or PS4 games on compatible devices like smartphones, tablets, PCs, and Macs, allowing you to game remotely over Wi-Fi or mobile data.";
+    license = licenses.unfree;
+    platforms = platforms.darwin;
+  };
+}
