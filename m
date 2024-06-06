From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lyssa: init at 0-unstable-2024-06-01
Date: Thu, 06 Jun 2024 17:08:32 +0000
Message-ID: <317793.patch.55a075d9a613@nixpkgs.nixlore.dev>
In-Reply-To: <317793@nixpkgs.nixlore.dev>
References: <317793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317793/commits/55a075d9a6139ffdbf96f158c888f02ec771d48f
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyssa/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ly/lyssa/package.nix

diff --git a/pkgs/by-name/ly/lyssa/package.nix b/pkgs/by-name/ly/lyssa/package.nix
new file mode 100644
index 000000000000..0fe1190fc236
--- /dev/null
+++ b/pkgs/by-name/ly/lyssa/package.nix
@@ -0,0 +1,81 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  taglib,
+  cglm,
+  libclipboard,
+  libxcb,
+  makeWrapper,
+  python3Packages,
+  ffmpeg,
+  yt-dlp,
+  miniaudio,
+  jq,
+  glfw,
+  exiftool,
+  stb,
+  libGL,
+}:
+
+stdenv.mkDerivation {
+  name = "lyssa";
+  version = "0-unstable-2024-06-01";
+
+  src = fetchFromGitHub {
+    owner = "cococry";
+    repo = "lyssa";
+    rev = "a7ebb786b005d9f716dfa99869e29660ca14c749";
+    hash = "sha256-jJx7V/ru6quvZhqkVK3OGguH81882fQXNdpLVp+g5sk=";
+  };
+
+  buildInputs = [
+    cglm
+    libclipboard
+    libxcb
+    glfw
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    taglib
+    makeWrapper
+  ];
+
+  postFixup =
+    let
+      runtimeDeps = lib.makeBinPath [
+        jq
+        exiftool
+        stb
+        miniaudio
+        yt-dlp
+        ffmpeg
+        python3Packages.glad
+      ];
+    in
+    ''
+      wrapProgram $out/bin/lyssa \
+      --prefix PATH : ${runtimeDeps}
+    '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/{applications,icons}}
+
+
+    install -Dm755 bin/lyssa -t $out/bin
+    install -D Lyssa.desktop -t $out/share/applications
+    mkdir -p $out/share/icons
+    cp -r logo $out/share/icons/lyssa
+  '';
+
+  hardeningDisable = [ "all" ];
+
+  meta = {
+    description = "Music player designed to be an aesthetic addition for every desktop";
+    homepage = "https://github.com/cococry/lyssa";
+    maintainers = with lib.maintainers; [ daru-san ];
+    mainProgram = "lyssa";
+    platforms = lib.platforms.linux;
+  };
+}
