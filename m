From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humblebundle-downloader: init at 0.4.3
Date: Sun, 16 Feb 2025 20:27:58 +0000
Message-ID: <382653.patch.a5b2caac92f3@nixpkgs.nixlore.dev>
In-Reply-To: <382653@nixpkgs.nixlore.dev>
References: <382653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382653/commits/a5b2caac92f37f372585738634bb5e10c72107a3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hu/humblebundle-downloader/package.nix    | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/hu/humblebundle-downloader/package.nix

diff --git a/pkgs/by-name/hu/humblebundle-downloader/package.nix b/pkgs/by-name/hu/humblebundle-downloader/package.nix
new file mode 100644
index 000000000000..3d5e4c15861d
--- /dev/null
+++ b/pkgs/by-name/hu/humblebundle-downloader/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "humblebundle-downloader";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xtream1101";
+    repo = "humblebundle-downloader";
+    tag = version;
+    hash = "sha256-fLfAGDKn6AWHJKsgQ0fBYdN6mGfZNrVs9n6Zo9VRgIY=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    parsel
+    requests
+  ];
+
+  meta = {
+    description = "Download your Humble Bundle Library";
+    mainProgram = "hbd";
+    homepage = "https://github.com/xtream1101/humblebundle-downloader";
+    changelog = "https://github.com/xtream1101/humblebundle-downloader/blob/${src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
