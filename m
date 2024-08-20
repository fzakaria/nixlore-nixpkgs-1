From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] pixelflasher: init at 7.6.0.0
Date: Tue, 20 Aug 2024 23:06:28 +0000
Message-ID: <336191.patch.ae4711369906@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/ae4711369906c518e108ade9d2bf04885d0a8a60
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 96 ++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixelflasher/package.nix

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
new file mode 100644
index 000000000000..6ea5b61f0911
--- /dev/null
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -0,0 +1,96 @@
+{
+  android-tools,
+  cacert,
+  fetchFromGitHub,
+  lib,
+  makeDesktopItem,
+  makeWrapper,
+  nix-update-script,
+  python311,
+  stdenv,
+  substituteAll,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pixelflasher";
+  version = "7.6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "badabing2005";
+    repo = "PixelFlasher";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5LKvLb7QiHZl80+T3+IcuhLyySkVQJl4E6ItJ8Cmdsw=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = with python311.pkgs; [
+    android-tools
+    attrdict
+    beautifulsoup4
+    bsdiff4
+    chardet
+    cryptography
+    darkdetect
+    httplib2
+    json5
+    lz4
+    markdown
+    platformdirs
+    protobuf
+    psutil
+    pyinstaller
+    pyperclip
+    requests
+    rsa
+    six
+    wxpython
+  ];
+
+  patchPhase = ''
+    # we set the default android-tools path for convenience
+    substituteInPlace config.py --replace-fail \
+      "platform_tools_path = None" "platform_tools_path = '${lib.getBin android-tools}/bin'"
+  '';
+
+  buildPhase = ''
+    sh build.sh
+  '';
+
+  installPhase = ''
+    install -D dist/PixelFlasher $out/bin/pixelflasher
+    install -D images/icon-dark-256.png $out/share/pixmaps/pixelflasher.png
+
+    ln -s ${finalAttrs.desktopItem}/share/applications $out/share/
+  '';
+
+  fixupPhase = ''
+    wrapProgram $out/bin/pixelflasher \
+      --set REQUESTS_CA_BUNDLE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      --set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION python
+  '';
+
+  desktopItem = makeDesktopItem {
+    desktopName = "PixelFlasher";
+    name = "pixelflasher";
+    exec = "pixelflasher";
+    icon = "pixelflasher";
+    categories = [ "Utility" ];
+    genericName = finalAttrs.meta.description;
+    noDisplay = false;
+    startupNotify = true;
+    terminal = false;
+    type = "Application";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pixel™ phone flashing GUI utility with features";
+    homepage = "https://github.com/badabing2005/PixelFlasher";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ cjshearer ];
+    mainProgram = "pixelflasher";
+    platforms = lib.platforms.all;
+  };
+})
