From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtwitch: migrate to by-name
Date: Tue, 06 Aug 2024 13:36:30 +0000
Message-ID: <332729.patch.a5466bd59105@nixpkgs.nixlore.dev>
In-Reply-To: <332729@nixpkgs.nixlore.dev>
References: <332729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332729/commits/a5466bd59105479a9a583af963f3eff1f3745228
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtwitch/package.nix  | 72 ++++++++++++++++++++++++++++
 pkgs/tools/video/wtwitch/default.nix | 72 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 72 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/wt/wtwitch/package.nix
 delete mode 100644 pkgs/tools/video/wtwitch/default.nix

diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
new file mode 100644
index 000000000000..0035e184540c
--- /dev/null
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -0,0 +1,72 @@
+{ bash
+, coreutils-prefixed
+, curl
+, fetchFromGitHub
+, gnused
+, gnugrep
+, installShellFiles
+, jq
+, lib
+, makeWrapper
+, mplayer
+, mpv
+, procps
+, scdoc
+, stdenv
+, streamlink
+, vlc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wtwitch";
+  version = "2.6.3";
+
+  src = fetchFromGitHub {
+    owner = "krathalan";
+    repo = pname;
+    rev = version;
+    hash = "sha256-2YLBuxGwGkav3zB2qMqM6yRXf7ZLqgULoJV4s5p+hSw=";
+  };
+
+  # hardcode SCRIPT_NAME because #150841
+  postPatch = ''
+    substituteInPlace src/wtwitch --replace 'readonly SCRIPT_NAME="''${0##*/}"' 'readonly SCRIPT_NAME="wtwitch"'
+  '';
+
+  buildPhase = ''
+    scdoc < src/wtwitch.1.scd > wtwitch.1
+  '';
+
+  nativeBuildInputs = [ scdoc installShellFiles makeWrapper ];
+
+  installPhase = ''
+    installManPage wtwitch.1
+    installShellCompletion --cmd wtwitch \
+      --bash src/wtwitch-completion.bash \
+      --zsh src/_wtwitch
+    install -Dm755 src/wtwitch $out/bin/wtwitch
+    wrapProgram $out/bin/wtwitch \
+      --set-default LANG en_US.UTF-8 \
+      --prefix PATH : ${lib.makeBinPath (lib.optionals stdenv.isLinux [ vlc ] ++ [
+        bash
+        coreutils-prefixed
+        curl
+        gnused
+        gnugrep
+        jq
+        mplayer
+        mpv
+        procps
+        streamlink
+      ])}
+  '';
+
+  meta = with lib; {
+    description = "Terminal user interface for Twitch";
+    homepage = "https://github.com/krathalan/wtwitch";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ urandom ];
+    platforms = platforms.all;
+    mainProgram = "wtwitch";
+  };
+}
diff --git a/pkgs/tools/video/wtwitch/default.nix b/pkgs/tools/video/wtwitch/default.nix
deleted file mode 100644
index 0035e184540c..000000000000
--- a/pkgs/tools/video/wtwitch/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ bash
-, coreutils-prefixed
-, curl
-, fetchFromGitHub
-, gnused
-, gnugrep
-, installShellFiles
-, jq
-, lib
-, makeWrapper
-, mplayer
-, mpv
-, procps
-, scdoc
-, stdenv
-, streamlink
-, vlc
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wtwitch";
-  version = "2.6.3";
-
-  src = fetchFromGitHub {
-    owner = "krathalan";
-    repo = pname;
-    rev = version;
-    hash = "sha256-2YLBuxGwGkav3zB2qMqM6yRXf7ZLqgULoJV4s5p+hSw=";
-  };
-
-  # hardcode SCRIPT_NAME because #150841
-  postPatch = ''
-    substituteInPlace src/wtwitch --replace 'readonly SCRIPT_NAME="''${0##*/}"' 'readonly SCRIPT_NAME="wtwitch"'
-  '';
-
-  buildPhase = ''
-    scdoc < src/wtwitch.1.scd > wtwitch.1
-  '';
-
-  nativeBuildInputs = [ scdoc installShellFiles makeWrapper ];
-
-  installPhase = ''
-    installManPage wtwitch.1
-    installShellCompletion --cmd wtwitch \
-      --bash src/wtwitch-completion.bash \
-      --zsh src/_wtwitch
-    install -Dm755 src/wtwitch $out/bin/wtwitch
-    wrapProgram $out/bin/wtwitch \
-      --set-default LANG en_US.UTF-8 \
-      --prefix PATH : ${lib.makeBinPath (lib.optionals stdenv.isLinux [ vlc ] ++ [
-        bash
-        coreutils-prefixed
-        curl
-        gnused
-        gnugrep
-        jq
-        mplayer
-        mpv
-        procps
-        streamlink
-      ])}
-  '';
-
-  meta = with lib; {
-    description = "Terminal user interface for Twitch";
-    homepage = "https://github.com/krathalan/wtwitch";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
-    platforms = platforms.all;
-    mainProgram = "wtwitch";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9aea4bf5262..e88bad58f5be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2075,8 +2075,6 @@ with pkgs;
     wine = wineWowPackages.stable;
   };
 
-  wtwitch = callPackage ../tools/video/wtwitch { };
-
   wwcd = callPackage ../tools/misc/wwcd { };
 
   writedisk = callPackage ../tools/misc/writedisk { };
