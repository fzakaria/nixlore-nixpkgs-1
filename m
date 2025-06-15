From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smoked-salmon: init at 0.9.6
Date: Sun, 15 Jun 2025 10:43:32 +0000
Message-ID: <416926.patch.9c8e02a0a34e@nixpkgs.nixlore.dev>
In-Reply-To: <416926@nixpkgs.nixlore.dev>
References: <416926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416926/commits/9c8e02a0a34e5e966fd58a4f619b46fee20e71ed
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 89 +++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/sm/smoked-salmon/package.nix

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
new file mode 100644
index 000000000000..57bc73392a7a
--- /dev/null
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  cambia,
+  ffmpeg-headless,
+  flac,
+  lame,
+  mp3val,
+  oxipng,
+  python3Packages,
+  sox,
+}:
+let
+  runtimeDeps = [
+    cambia
+    oxipng
+    ffmpeg-headless
+    flac
+    lame
+    mp3val
+    sox
+  ];
+in
+python3Packages.buildPythonApplication rec {
+  pname = "smoked-salmon";
+  version = "0.9.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "smokin-salmon";
+    repo = "smoked-salmon";
+    tag = version;
+    hash = "sha256-GxH2hqA/11yqLC8fH3GVvfohAmTxy/ibqxa0Xcupxn0=";
+  };
+
+  # Upstream tends to use very narrow version constraints
+  pythonRelaxDeps = true;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    aiohttp-jinja2
+    beautifulsoup4
+    bitstring
+    click
+    filetype
+    httpx
+    jinja2
+    msgspec
+    musicbrainzngs
+    mutagen
+    platformdirs
+    pyperclip
+    qbittorrent-api
+    ratelimit
+    requests
+    rich
+    send2trash
+    setuptools
+    torf
+    tqdm
+    unidecode
+    wheel
+  ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath runtimeDeps)
+  ];
+
+  passthru = {
+    inherit runtimeDeps;
+  };
+
+  meta = {
+    description = "Uploading script for Gazelle-based music trackers";
+    homepage = "https://github.com/smokin-salmon/smoked-salmon";
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "salmon";
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
