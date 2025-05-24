From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gamdl: init at 2.4.2
Date: Sat, 24 May 2025 01:58:51 +0000
Message-ID: <410377.patch.ed6e2483d830@nixpkgs.nixlore.dev>
In-Reply-To: <410377@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377/commits/ed6e2483d8309f38e40f29f4b0fcdd4c0fd5c866
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamdl/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamdl/package.nix

diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
new file mode 100644
index 000000000000..f5d1002d481d
--- /dev/null
+++ b/pkgs/by-name/ga/gamdl/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+
+  # buildInputs
+  ffmpeg,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gamdl";
+  version = "2.4.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hxrhU5eUnz5xh6UL0D9R1YlPJFf/buoIBkIzBiqCC2Y=";
+  };
+
+  build-system = with python3Packages; [ flit ];
+
+  buildInputs = [ ffmpeg ];
+
+  dependencies = with python3Packages; [
+    click
+    colorama
+    inquirerpy
+    m3u8
+    mutagen
+    pillow
+    pywidevine
+    yt-dlp
+  ];
+
+  meta = {
+    description = "CLI for downloading songs and videos from Apple Music";
+    homepage = "https://github.com/glomatico/gamdl";
+    changelog = "https://github.com/glomatico/gamdl/releases/tag/v${version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ valentinegb ];
+    mainProgram = "gamdl";
+  };
+}
