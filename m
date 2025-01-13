From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beatprints: init at 1.1.4
Date: Mon, 13 Jan 2025 20:15:35 +0000
Message-ID: <373546.patch.c6700eedca55@nixpkgs.nixlore.dev>
In-Reply-To: <373546@nixpkgs.nixlore.dev>
References: <373546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373546/commits/c6700eedca5516deb0cbd1af46beaa39a0bf41e4
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beatprints/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/be/beatprints/package.nix

diff --git a/pkgs/by-name/be/beatprints/package.nix b/pkgs/by-name/be/beatprints/package.nix
new file mode 100644
index 000000000000..90e90c64d91e
--- /dev/null
+++ b/pkgs/by-name/be/beatprints/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "BeatPrints";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TrueMyst";
+    repo = "BeatPrints";
+    rev = "v${version}";
+    hash = "sha256-HtYPEnHbJarSC3P337l3IGagk62FgEohSAVyv6PBnIs=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "Pillow"
+    "rich"
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    pylette
+    lrclibapi
+    fonttools
+    questionary
+    rich
+    toml
+    pillow
+    spotipy
+  ];
+
+  meta = with lib; {
+    description = "Create eye-catching, Pinterest-style music posters effortlessly";
+    longDescription = ''
+      Create eye-catching, Pinterest-style music posters effortlessly. BeatPrints integrates with Spotify and LRClib API to help you design custom posters for your favorite tracks or albums. 🍀
+    '';
+    homepage = "https://beatprints.readthedocs.io";
+    changelog = "https://github.com/TrueMyst/BeatPrints/releases/tag/v${version}";
+    mainProgram = "beatprints";
+    license = licenses.cc-by-nc-sa-40;
+    maintainers = with maintainers; [ DataHearth ];
+    platforms = platforms.all;
+  };
+}
