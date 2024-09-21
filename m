From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] isponsorblocktv: init at 2.2.1
Date: Sat, 21 Sep 2024 21:39:24 +0000
Message-ID: <343585.patch.5892f519c149@nixpkgs.nixlore.dev>
In-Reply-To: <343585@nixpkgs.nixlore.dev>
References: <343585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343585/commits/5892f519c149c227cd4522cc5779de48a48e75d2
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/package.nix   |  1 +
 pkgs/by-name/is/isponsorblocktv/pypackage.nix | 69 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/is/isponsorblocktv/package.nix
 create mode 100644 pkgs/by-name/is/isponsorblocktv/pypackage.nix

diff --git a/pkgs/by-name/is/isponsorblocktv/package.nix b/pkgs/by-name/is/isponsorblocktv/package.nix
new file mode 100644
index 000000000000..2ed625e7ebaa
--- /dev/null
+++ b/pkgs/by-name/is/isponsorblocktv/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.callPackage ./pypackage.nix { }
diff --git a/pkgs/by-name/is/isponsorblocktv/pypackage.nix b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
new file mode 100644
index 000000000000..949895763e11
--- /dev/null
+++ b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonApplication,
+  fetchFromGitHub,
+  lib,
+  hatchling,
+  hatch-requirements-txt,
+  aiohttp,
+  appdirs,
+  async-cache,
+  pyytlounge,
+  rich-click,
+  rich,
+  ssdp,
+  textual-slider,
+  textual,
+  xmltodict,
+  pythonRelaxDepsHook,
+}:
+buildPythonApplication rec {
+  pname = "iSponsorBlockTV";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "dmunozv04";
+    repo = "iSponsorBlockTV";
+    rev = "v${version}";
+    hash = "sha256-v5NF6o+9IxusYNebs2a9fgHCHZNN9hHLQurujhmdsgU=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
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
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
+  pythonRemoveDeps = [ "argparse" ];
+
+  pythonRelaxDeps = [
+    "aiohttp"
+    "pyytlounge"
+    "textual-slider"
+    "textual"
+  ];
+
+  meta = {
+    homepage = "https://github.com/dmunozv04/iSponsorBlockTV";
+    description = "SponsorBlock client for all YouTube TV clients";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lukegb ];
+    mainProgram = "iSponsorBlockTV";
+    platforms = lib.platforms.linux;
+  };
+}
