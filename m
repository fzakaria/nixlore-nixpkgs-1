From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imfile: init at 1.1.0
Date: Sun, 26 May 2024 10:29:34 +0000
Message-ID: <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
In-Reply-To: <314821@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821/commits/612f0d422f2b5ea85601026a8a3552d8a92ca7d4
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imfile/package.nix | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/im/imfile/package.nix

diff --git a/pkgs/by-name/im/imfile/package.nix b/pkgs/by-name/im/imfile/package.nix
new file mode 100644
index 000000000000..c10e996a6d39
--- /dev/null
+++ b/pkgs/by-name/im/imfile/package.nix
@@ -0,0 +1,70 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, makeWrapper
+, electron_30
+}:
+let
+  pname = "imfile";
+  version = "1.1.0";
+
+  buildUrl = arch: "https://github.com/imfile-io/imfile-desktop/releases/download/v${version}/imFile_${version}_${arch}.deb";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = buildUrl "amd64";
+      hash = "sha256-ZNbw0fobzY/AfmxDItSsocOoQy9i0ZQ8jjMcrKMUPvQ=";
+    };
+
+    aarch64-linux = fetchurl {
+      url = buildUrl "arm64";
+      hash = "sha256-7mvibLdUrzYZV7r8fv0zwKJHs61nk+6lW1GYFELdwVU=";
+    };
+
+    armv7l-linux = fetchurl {
+      url = buildUrl "armv7l";
+      hash = "sha256-vYU0kBIWcJ4yfZf7B4hcB43/fObOgGva5RrHO3GRnyo=";
+    };
+  };
+
+  src = srcs.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/opt/imFile
+    cp -r opt/imFile/{resources,locales} $out/opt/imFile
+    cp -r usr/share $out/share
+
+    substituteInPlace $out/share/applications/imfile.desktop \
+      --replace-fail "/opt/imFile/imfile" "$out/bin/imfile"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron_30}/bin/electron $out/bin/imfile \
+      --add-flags $out/opt/imFile/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --set-default ELECTRON_IS_DEV 0
+  '';
+
+  meta = with lib; {
+    description = "A full-featured download manager";
+    homepage = "https://imfile.io";
+    changelog = "https://github.com/imfile-io/imfile-desktop/releases/tag/v${version}";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
+    mainProgram = "imfile";
+    maintainers = with maintainers; [ Zh40Le1ZOOB ];
+  };
+}
