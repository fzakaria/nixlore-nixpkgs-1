From: "nikhil.singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Thu, 26 Jun 2025 13:45:37 +0000
Message-ID: <420244.patch.64d601469ca0@nixpkgs.nixlore.dev>
In-Reply-To: <420244@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244/commits/64d601469ca05dcf2d4529b92513913ac8c0f503
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: Acid Bong <acidbong@tilde.club>
Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/fz/fzf-preview/package.nix | 90 +++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/fz/fzf-preview/package.nix

diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
new file mode 100644
index 000000000000..c636114ff510
--- /dev/null
+++ b/pkgs/by-name/fz/fzf-preview/package.nix
@@ -0,0 +1,90 @@
+{
+  atool,
+  bat,
+  catdoc,
+  chafa,
+  exiftool,
+  eza,
+  fetchFromGitHub,
+  ffmpegthumbnailer,
+  file,
+  glow,
+  gnumeric,
+  jq,
+  lib,
+  libcdio,
+  makeWrapper,
+  mediainfo,
+  odt2txt,
+  openssl,
+  p7zip,
+  poppler-utils,
+  stdenv,
+  w3m,
+}:
+
+stdenv.mkDerivation {
+  pname = "fzf-preview";
+  version = "0-unstable-2025-06-26";
+
+  src = fetchFromGitHub {
+    owner = "niksingh710";
+    repo = "fzf-preview";
+    rev = "5f6e936d1c3943192f9bdade71cff8879bdab3a6";
+    hash = "sha256-vDgYv9PjQQYcMKG97ryncd30JPplnEqAKBp5hAE0E+o=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin/ ./fzf-preview
+
+    wrapProgram $out/bin/fzf-preview \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          atool
+          bat
+          catdoc
+          chafa
+          exiftool
+          eza
+          ffmpegthumbnailer
+          file
+          glow
+          gnumeric
+          jq
+          libcdio
+          mediainfo
+          odt2txt
+          openssl
+          p7zip
+          poppler-utils
+          w3m
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple fzf preview script for previewing any filetype in fzf's preview window";
+
+    longDescription = ''
+      fzf-preview is a lightweight Bash script designed to enhance the user experience
+      with fzf (fuzzy finder) by providing instant previews of files directly in the
+      fzf preview pane. It supports a wide variety of filetypes—including images and
+      text—and delivers relevant file information in the terminal. The script aims to
+      be simple, fast, and highly compatible, making it a useful tool for anyone
+      leveraging fzf for file navigation or search.
+    '';
+    homepage = "https://github.com/niksingh710/fzf-preview";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      niksingh710
+    ];
+    mainProgram = "fzf-preview";
+    platforms = lib.platforms.unix;
+  };
+}
