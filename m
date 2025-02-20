From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stremio: move to by-name
Date: Thu, 20 Feb 2025 15:26:34 +0000
Message-ID: <383674.patch.2b64868badb7@nixpkgs.nixlore.dev>
In-Reply-To: <383674@nixpkgs.nixlore.dev>
References: <383674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383674/commits/2b64868badb7a4ccae73022d8554b7e2d71d6dca
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/stremio/default.nix | 66 ---------------------
 pkgs/by-name/st/stremio/package.nix         | 66 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/video/stremio/default.nix
 create mode 100644 pkgs/by-name/st/stremio/package.nix

diff --git a/pkgs/applications/video/stremio/default.nix b/pkgs/applications/video/stremio/default.nix
deleted file mode 100644
index 0bfc18fb2e1e..000000000000
--- a/pkgs/applications/video/stremio/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  ffmpeg,
-  mpv,
-  nodejs,
-  qmake,
-  qtwebengine,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "stremio-shell";
-  version = "4.4.168";
-
-  src = fetchFromGitHub {
-    owner = "Stremio";
-    repo = pname;
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-pz1mie0kJov06GcyitvZu5Gg0Vz3YnigjDqFujGKqZM=";
-  };
-
-  server = fetchurl {
-    url = "https://s3-eu-west-1.amazonaws.com/stremio-artifacts/four/v${version}/server.js";
-    hash = "sha256-aD3niQpgq1EiZLacnEFgmqUV+bc4rvGN9IA+9T4XF10=";
-  };
-
-  buildInputs = [
-    qtwebengine
-    mpv
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  postInstall = ''
-    mkdir -p $out/{bin,share/applications}
-    ln -s $out/opt/stremio/stremio $out/bin/stremio
-    mv $out/opt/stremio/smartcode-stremio.desktop $out/share/applications
-    install -Dm 644 images/stremio_window.png $out/share/pixmaps/smartcode-stremio.png
-    ln -s ${nodejs}/bin/node $out/opt/stremio/node
-    ln -s $server $out/opt/stremio/server.js
-    wrapProgram $out/bin/stremio \
-      --suffix PATH ":" ${lib.makeBinPath [ ffmpeg ]}
-  '';
-
-  meta = with lib; {
-    mainProgram = "stremio";
-    description = "Modern media center that gives you the freedom to watch everything you want";
-    homepage = "https://www.stremio.com/";
-    # (Server-side) web UI is closed source now, apparently they work on open-sourcing it.
-    # server.js appears to be MIT-licensed, but I can't find how they actually build it.
-    # https://www.reddit.com/r/StremioAddons/comments/n2ob04/a_summary_of_how_stremio_works_internally_and/
-    license = with licenses; [
-      gpl3
-      mit
-    ];
-    maintainers = with maintainers; [ abbradar ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/st/stremio/package.nix b/pkgs/by-name/st/stremio/package.nix
new file mode 100644
index 000000000000..0bfc18fb2e1e
--- /dev/null
+++ b/pkgs/by-name/st/stremio/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  ffmpeg,
+  mpv,
+  nodejs,
+  qmake,
+  qtwebengine,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stremio-shell";
+  version = "4.4.168";
+
+  src = fetchFromGitHub {
+    owner = "Stremio";
+    repo = pname;
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-pz1mie0kJov06GcyitvZu5Gg0Vz3YnigjDqFujGKqZM=";
+  };
+
+  server = fetchurl {
+    url = "https://s3-eu-west-1.amazonaws.com/stremio-artifacts/four/v${version}/server.js";
+    hash = "sha256-aD3niQpgq1EiZLacnEFgmqUV+bc4rvGN9IA+9T4XF10=";
+  };
+
+  buildInputs = [
+    qtwebengine
+    mpv
+  ];
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  postInstall = ''
+    mkdir -p $out/{bin,share/applications}
+    ln -s $out/opt/stremio/stremio $out/bin/stremio
+    mv $out/opt/stremio/smartcode-stremio.desktop $out/share/applications
+    install -Dm 644 images/stremio_window.png $out/share/pixmaps/smartcode-stremio.png
+    ln -s ${nodejs}/bin/node $out/opt/stremio/node
+    ln -s $server $out/opt/stremio/server.js
+    wrapProgram $out/bin/stremio \
+      --suffix PATH ":" ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  meta = with lib; {
+    mainProgram = "stremio";
+    description = "Modern media center that gives you the freedom to watch everything you want";
+    homepage = "https://www.stremio.com/";
+    # (Server-side) web UI is closed source now, apparently they work on open-sourcing it.
+    # server.js appears to be MIT-licensed, but I can't find how they actually build it.
+    # https://www.reddit.com/r/StremioAddons/comments/n2ob04/a_summary_of_how_stremio_works_internally_and/
+    license = with licenses; [
+      gpl3
+      mit
+    ];
+    maintainers = with maintainers; [ abbradar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94c4bb31d57c..e54859dbcd0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4996,8 +4996,6 @@ with pkgs;
 
   stm32loader = with python3Packages; toPythonApplication stm32loader;
 
-  stremio = qt5.callPackage ../applications/video/stremio { };
-
   solanum = callPackage ../servers/irc/solanum {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
