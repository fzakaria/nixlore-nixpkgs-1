From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] swingmusic: init at 1.4.8
Date: Thu, 23 May 2024 07:11:02 +0000
Message-ID: <313895.patch.e167679ab8d3@nixpkgs.nixlore.dev>
In-Reply-To: <313895@nixpkgs.nixlore.dev>
References: <313895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313895/commits/e167679ab8d3298e3953377f2a5dedfe3558815f
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swingmusic/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/sw/swingmusic/package.nix

diff --git a/pkgs/by-name/sw/swingmusic/package.nix b/pkgs/by-name/sw/swingmusic/package.nix
new file mode 100644
index 000000000000..15f988aad5e4
--- /dev/null
+++ b/pkgs/by-name/sw/swingmusic/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  ffmpeg,
+  libav,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "swingmusic";
+  version = "1.4.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "swingmx";
+    repo = "SwingMusic";
+    rev = "v${version}";
+    hash = "sha256-Bm7RBmVRCRvAxculH9an05yj7Rta0yttCfyJnMvwbjI=";
+  };
+
+  nativeBuildInputs = [ python3.pkgs.poetry-core ];
+  buildInputs = [
+    ffmpeg
+    libav
+  ];
+  propagatedBuildInputs = with python3.pkgs; [
+    colorgram-py
+    flask
+    flask-compress
+    flask-cors
+    flask-restful
+    locust
+    pendulum
+    pillow
+    psutil
+    rapidfuzz
+    requests
+    setproctitle
+    show-in-file-manager
+    tabulate
+    tinytag
+    tqdm
+    unidecode
+    waitress
+    watchdog
+  ];
+
+  meta = with lib; {
+    description = "A beautiful, self-hosted music player for your local audio files";
+    homepage = "https://github.com/swingmx/SwingMusic";
+    license = licenses.mit;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "swing-music";
+  };
+}
