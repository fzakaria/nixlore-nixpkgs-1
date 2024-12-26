From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Termius-beta: init at 9.9.0
Date: Thu, 26 Dec 2024 05:30:12 +0000
Message-ID: <368256.patch.f1a8675d337e@nixpkgs.nixlore.dev>
In-Reply-To: <368256@nixpkgs.nixlore.dev>
References: <368256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368256/commits/f1a8675d337eca115991d5730f6a037cb233331c
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termius-beta/package.nix | 115 +++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/te/termius-beta/package.nix

diff --git a/pkgs/by-name/te/termius-beta/package.nix b/pkgs/by-name/te/termius-beta/package.nix
new file mode 100644
index 000000000000..37ab6eae92b8
--- /dev/null
+++ b/pkgs/by-name/te/termius-beta/package.nix
@@ -0,0 +1,115 @@
+{
+  autoPatchelfHook,
+  squashfsTools,
+  alsa-lib,
+  fetchurl,
+  makeDesktopItem,
+  makeWrapper,
+  stdenv,
+  lib,
+  libsecret,
+  mesa,
+  udev,
+  wrapGAppsHook3,
+  writeScript,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "termius-beta";
+  version = "9.9.0";
+  revision = "341";
+
+  src = fetchurl {
+    # find the latest version with
+    # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-beta | jq '.version'
+    # and the url with
+    # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-beta | jq '.download_url' -r
+    # and the sha512 with
+    # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-beta | jq '.download_sha512' -r
+    url = "https://api.snapcraft.io/api/v1/snaps/download/yyZzRdoyiRz3EM7iuvjhaIjDfnlFJcZs_${revision}.snap";
+    hash = "sha512-PnFLD6LJqYcg1ESjWQZ8zZUTDyquXdyQXuB9JYE9Ptjl9VJYx/GoUi9wRCBaBaNn81G1mr+nAxVYXXJg5YxLJw==";
+  };
+
+  desktopItem = makeDesktopItem {
+    categories = [ "Network" ];
+    comment = "The SSH client that works on Desktop and Mobile";
+    desktopName = "Termius";
+    exec = "termius-beta";
+    genericName = "Cross-platform SSH client";
+    icon = "termius-beta";
+    name = "termius-beta";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+  dontWrapGApps = true;
+
+  # TODO: migrate off autoPatchelfHook and use nixpkgs' electron
+  nativeBuildInputs = [
+    autoPatchelfHook
+    squashfsTools
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libsecret
+    mesa
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    unsquashfs "$src"
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cd squashfs-root
+    mkdir -p $out/opt/termius
+    cp -r ./ $out/opt/termius
+    mkdir -p "$out/share/applications" "$out/share/pixmaps"
+    cp "${desktopItem}/share/applications/"* "$out/share/applications"
+    cp meta/gui/icon.png $out/share/pixmaps/termius-beta.png
+    runHook postInstall
+  '';
+
+  runtimeDependencies = [ (lib.getLib udev) ];
+
+  postFixup = ''
+    makeWrapper $out/opt/termius/termius-beta $out/bin/termius-beta \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  passthru.updateScript = writeScript "update-termius" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl jq
+    set -eu -o pipefail
+    data=$(curl -H 'X-Ubuntu-Series: 16' \
+    'https://api.snapcraft.io/api/v1/snaps/details/termius-beta?fields=download_sha512,revision,version')
+    version=$(jq -r .version <<<"$data")
+    if [[ "x$UPDATE_NIX_OLD_VERSION" != "x$version" ]]; then
+        revision=$(jq -r .revision <<<"$data")
+        hash=$(nix hash to-sri "sha512:$(jq -r .download_sha512 <<<"$data")")
+        update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$hash"
+        update-source-version --ignore-same-hash --version-key=revision "$UPDATE_NIX_ATTR_PATH" "$revision" "$hash"
+    fi
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform SSH client with cloud data sync and more";
+    homepage = "https://termius.com/";
+    downloadPage = "https://termius.com/linux/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      Br1ght0ne
+      th0rgal
+      Rishik-Y
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "termius-beta";
+  };
+}
