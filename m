From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glight: init at 0.9.2
Date: Sun, 25 May 2025 13:24:07 +0000
Message-ID: <410800.patch.0d20e7c3f8c1@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800/commits/0d20e7c3f8c1351d74603690c0fdbf1b1491e6c5
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glight/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gl/glight/package.nix

diff --git a/pkgs/by-name/gl/glight/package.nix b/pkgs/by-name/gl/glight/package.nix
new file mode 100644
index 000000000000..6834b4cad328
--- /dev/null
+++ b/pkgs/by-name/gl/glight/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+
+  gtkmm3,
+  aubio,
+  flac,
+  alsa-lib,
+  ola,
+  protobuf_21,
+  boost,
+
+  gsettings-desktop-schemas,
+
+  nix-update-script,
+}:
+let
+  version = "0.9.3";
+in
+stdenv.mkDerivation {
+  pname = "glight";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "aroffringa";
+    repo = "glight";
+    tag = "v${version}";
+    hash = "sha256-b5GO692NJ5AIRhA4v168DDYoFEVwNETrYyPBv+zuZFY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtkmm3
+    aubio
+    flac
+    alsa-lib
+    ola
+    protobuf_21 # required by OLA with strictDeps
+    boost
+
+    gsettings-desktop-schemas
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ ola ]}"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/aroffringa/glight";
+    description = "DMX controller software for live control of stage lighting";
+    maintainers = with lib.maintainers; [ axka ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "glight";
+  };
+}
