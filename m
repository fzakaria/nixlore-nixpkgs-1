From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-gallery-view: init at 0-unstable-2024-09-27
Date: Tue, 22 Apr 2025 11:32:38 +0000
Message-ID: <400820.patch.656eb868dd18@nixpkgs.nixlore.dev>
In-Reply-To: <400820@nixpkgs.nixlore.dev>
References: <400820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400820/commits/656eb868dd187644e6be1b0e2c38f3f3f51be7fd
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/mpv-gallery-view.nix    | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix

diff --git a/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix b/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix
new file mode 100644
index 000000000000..d62f03b83267
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+  extraThumbgens ? 0,
+}:
+let
+  zeroPad =
+    num: width:
+    let
+      len = builtins.stringLength (toString num);
+      padLen = lib.max 0 (width - len);
+      padding = lib.concatStrings (builtins.genList (_: "0") padLen);
+    in
+    "${padding}${toString num}";
+  width = builtins.stringLength (toString extraThumbgens);
+  extraThumbgenScripts = builtins.genList (
+    i: "gallery-thumbgen.${zeroPad (i + 1) width}.lua"
+  ) extraThumbgens;
+in
+buildLua (finalAttrs: {
+  pname = "mpv-gallery-view";
+  version = "0-unstable-2024-09-27";
+
+  src = fetchFromGitHub {
+    owner = "occivink";
+    repo = "mpv-gallery-view";
+    rev = "4a8e664d52679fff3f05f29aa7a54b86150704bc";
+    hash = "sha256-u4PQtTKdE357G1X+Ag0Dexd/jhmZVsAXxdUgEp8bMPw=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      scripts/contact-sheet.lua \
+      scripts/playlist-view.lua \
+      --replace-fail "~~/script-modules/?.lua;" "$out/share/mpv/script-modules/?.lua;"
+  '';
+
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/mpv/scripts scripts/*.lua
+    install -Dm444 -t $out/share/mpv/script-modules script-modules/*.lua
+
+    for thumbgen in ${lib.escapeShellArgs extraThumbgenScripts}; do
+      ln -s $out/share/mpv/scripts/gallery-thumbgen.lua $out/share/mpv/scripts/"$thumbgen"
+    done
+
+    runHook postInstall
+  '';
+
+  scriptPath = "playlist-view.lua";
+  extraScripts = [
+    "contact-sheet.lua"
+    "gallery-thumbgen.lua"
+  ]
+  ++ extraThumbgenScripts;
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    extraWrapperArgs = map (script: [
+      "--add-flags"
+      "--script=${finalAttrs.finalPackage}/share/mpv/scripts/${script}"
+    ]) finalAttrs.extraScripts;
+  };
+
+  meta = {
+    description = "Gallery-view scripts for mpv";
+    homepage = "https://github.com/occivink/mpv-gallery-view";
+    platforms = lib.platforms.all;
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ musjj ];
+  };
+})
