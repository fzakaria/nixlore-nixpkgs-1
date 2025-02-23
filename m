From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: 2.2.1 -> 2.3.1
Date: Sun, 23 Feb 2025 02:28:32 +0000
Message-ID: <384407.patch.eb427bd3bf93@nixpkgs.nixlore.dev>
In-Reply-To: <384407@nixpkgs.nixlore.dev>
References: <384407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384407/commits/eb427bd3bf9305c5dc4581b2e5bcf4bbdd084b9f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmunozv04/iSponsorBlockTV/compare/v2.2.1...v2.3.1

Changelog: https://github.com/dmunozv04/iSponsorBlockTV/releases/tag/v2.3.1
---
 pkgs/by-name/is/isponsorblocktv/package.nix   | 50 ++++++++++++-
 pkgs/by-name/is/isponsorblocktv/pypackage.nix | 70 -------------------
 2 files changed, 49 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/is/isponsorblocktv/pypackage.nix

diff --git a/pkgs/by-name/is/isponsorblocktv/package.nix b/pkgs/by-name/is/isponsorblocktv/package.nix
index 2ed625e7ebaa..0806802a5940 100644
--- a/pkgs/by-name/is/isponsorblocktv/package.nix
+++ b/pkgs/by-name/is/isponsorblocktv/package.nix
@@ -1 +1,49 @@
-{ python3Packages }: python3Packages.callPackage ./pypackage.nix { }
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "isponsorblocktv";
+  version = "2.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dmunozv04";
+    repo = "iSponsorBlockTV";
+    tag = "v${version}";
+    hash = "sha256-4HGhPUnors7T2UVZCLVIcGX63SRU3PZ1JQ+zf2ZV8/M=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-requirements-txt
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    appdirs
+    async-cache
+    pyytlounge
+    rich-click
+    rich
+    ssdp
+    textual-slider
+    textual
+    xmltodict
+  ];
+
+  # all dependencies are pinned to exact version numbers
+  pythonRelaxDeps = true;
+
+  meta = {
+    homepage = "https://github.com/dmunozv04/iSponsorBlockTV";
+    changelog = "https://github.com/dmunozv04/iSponsorBlockTV/releases/tag/${src.tag}";
+    description = "SponsorBlock client for all YouTube TV clients";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lukegb ];
+    mainProgram = "iSponsorBlockTV";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/is/isponsorblocktv/pypackage.nix b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
deleted file mode 100644
index 788f52221b63..000000000000
--- a/pkgs/by-name/is/isponsorblocktv/pypackage.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  lib,
-  hatchling,
-  hatch-requirements-txt,
-  aiohttp,
-  appdirs,
-  async-cache,
-  pyytlounge,
-  rich-click,
-  rich,
-  ssdp,
-  textual-slider,
-  textual,
-  xmltodict,
-  pythonRelaxDepsHook,
-}:
-buildPythonApplication rec {
-  pname = "iSponsorBlockTV";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "dmunozv04";
-    repo = "iSponsorBlockTV";
-    rev = "v${version}";
-    hash = "sha256-v5NF6o+9IxusYNebs2a9fgHCHZNN9hHLQurujhmdsgU=";
-  };
-
-  pyproject = true;
-
-  build-system = [
-    hatchling
-    hatch-requirements-txt
-  ];
-
-  dependencies = [
-    aiohttp
-    appdirs
-    async-cache
-    pyytlounge
-    rich-click
-    rich
-    ssdp
-    textual-slider
-    textual
-    xmltodict
-  ];
-
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-
-  pythonRemoveDeps = [ "argparse" ];
-
-  pythonRelaxDeps = [
-    "aiohttp"
-    "pyytlounge"
-    "textual-slider"
-    "textual"
-    "rich"
-  ];
-
-  meta = {
-    homepage = "https://github.com/dmunozv04/iSponsorBlockTV";
-    description = "SponsorBlock client for all YouTube TV clients";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ lukegb ];
-    mainProgram = "iSponsorBlockTV";
-    platforms = lib.platforms.linux;
-  };
-}
