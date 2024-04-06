From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: Allow configuring optionals via passthru.
Date: Sat, 06 Apr 2024 12:50:58 +0000
Message-ID: <302094.patch.50695ee2da67@nixpkgs.nixlore.dev>
In-Reply-To: <302094@nixpkgs.nixlore.dev>
References: <302094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302094/commits/50695ee2da67605cc0782a02050bbaf079a35ebc
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix |  63 ------------
 pkgs/by-name/an/ani-cli/package.nix         | 105 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 105 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/video/ani-cli/default.nix
 create mode 100644 pkgs/by-name/an/ani-cli/package.nix

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
deleted file mode 100644
index f4d174474df2..000000000000
--- a/pkgs/applications/video/ani-cli/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ fetchFromGitHub
-, makeWrapper
-, stdenvNoCC
-, lib
-, gnugrep
-, gnused
-, curl
-, catt
-, syncplay
-, ffmpeg
-, fzf
-, aria2
-, withMpv ? true, mpv
-, withVlc ? false, vlc
-, withIina ? false, iina
-, chromecastSupport ? false
-, syncSupport ? false
-}:
-
-assert withMpv || withVlc || withIina;
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ani-cli";
-  version = "4.8";
-
-  src = fetchFromGitHub {
-    owner = "pystardust";
-    repo = "ani-cli";
-    rev = "v${version}";
-    hash = "sha256-vntCiWaONndjU622c1BoCoASQxQf/i7yO0x+70OxzPU=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  runtimeDependencies =
-    let player = []
-        ++ lib.optional withMpv mpv
-        ++ lib.optional withVlc vlc
-        ++ lib.optional withIina iina;
-    in [ gnugrep gnused curl fzf ffmpeg aria2 ]
-      ++ player
-      ++ lib.optional chromecastSupport catt
-      ++ lib.optional syncSupport syncplay;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ani-cli $out/bin/ani-cli
-
-    wrapProgram $out/bin/ani-cli \
-      --prefix PATH : ${lib.makeBinPath runtimeDependencies}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/pystardust/ani-cli";
-    description = "A cli tool to browse and play anime";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ skykanin ];
-    platforms = platforms.unix;
-    mainProgram = "ani-cli";
-  };
-}
diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
new file mode 100644
index 000000000000..7ae6e1c5dddf
--- /dev/null
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -0,0 +1,105 @@
+{ fetchFromGitHub
+, makeWrapper
+, stdenvNoCC
+, lib
+, gnugrep
+, gnused
+, curl
+, catt
+, syncplay
+, ffmpeg
+, fzf
+, aria2
+, withMpv ? true, mpv
+, withVlc ? false, vlc
+, withIina ? false, iina
+, chromecastSupport ? false
+, syncSupport ? false
+, ani-cli
+}:
+
+assert withMpv || withVlc || withIina;
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ani-cli";
+  version = "4.8";
+
+  src = fetchFromGitHub {
+    owner = "pystardust";
+    repo = "ani-cli";
+    rev = "v${version}";
+    hash = "sha256-vntCiWaONndjU622c1BoCoASQxQf/i7yO0x+70OxzPU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  runtimeDependencies =
+    let player = []
+        ++ lib.optional withMpv mpv
+        ++ lib.optional withVlc vlc
+        ++ lib.optional withIina iina;
+    in [ gnugrep gnused curl fzf ffmpeg aria2 ]
+      ++ player
+      ++ lib.optional chromecastSupport catt
+      ++ lib.optional syncSupport syncplay;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ani-cli $out/bin/ani-cli
+
+    wrapProgram $out/bin/ani-cli \
+      --prefix PATH : ${lib.makeBinPath runtimeDependencies}
+
+    runHook postInstall
+  '';
+
+  passthru = lib.attrsets.filterAttrs (n: v: n != "tmpAttrSet") ( builtins.foldl' ( acc: elem:
+      rec {
+        tmpAttrset = {
+          withMpv = if elem == "Mpv" then true else false;
+          "with${elem}" = true;
+        };
+
+        "with${elem}" = ani-cli.override tmpAttrset;
+
+        "with${elem}AndSync" = ani-cli.override (
+        {
+          syncSupport = true;
+        }//tmpAttrset);
+
+        "with${elem}AndCast" = ani-cli.override (
+        {
+          chromecastSupport = true;
+        }//tmpAttrset);
+
+        "with${elem}AndSyncCast" = ani-cli.override (
+        {
+          syncSupport = true;
+          chromecastSupport = true;
+        }//tmpAttrset);
+
+      }//acc ) {
+        withCast = ani-cli.override
+        {
+          chromecastSupport = true;
+        };
+        withSync = ani-cli.override
+        {
+          syncSupport = true;
+        };
+        withSyncCast = ani-cli.override
+        {
+          syncSupport = true;
+          chromecastSupport = true;
+        };
+      } [ "Mpv" "Vlc" "Iina" ]);
+
+  meta = with lib; {
+    homepage = "https://github.com/pystardust/ani-cli";
+    description = "A cli tool to browse and play anime";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ skykanin rucadi ];
+    platforms = platforms.unix;
+    mainProgram = "ani-cli";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fea92ed7f74..a998bd3a67ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -253,8 +253,6 @@ with pkgs;
 
   ariang = callPackage ../servers/ariang { };
 
-  ani-cli = callPackage ../applications/video/ani-cli { };
-
   dra-cla = callPackage ../applications/video/dra-cla { };
 
   anime-downloader = callPackage ../applications/video/anime-downloader { };
