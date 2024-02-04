From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] farge: migrate to pkgs/by-name
Date: Sun, 04 Feb 2024 17:55:00 +0000
Message-ID: <286331.patch.0821541f6561@nixpkgs.nixlore.dev>
In-Reply-To: <286331@nixpkgs.nixlore.dev>
References: <286331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286331/commits/0821541f6561361706ff0cce830acf24eba3bbc0
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/farge/package.nix | 57 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/farge/default.nix | 57 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/fa/farge/package.nix
 delete mode 100644 pkgs/tools/misc/farge/default.nix

diff --git a/pkgs/by-name/fa/farge/package.nix b/pkgs/by-name/fa/farge/package.nix
new file mode 100644
index 000000000000..1abffc64e026
--- /dev/null
+++ b/pkgs/by-name/fa/farge/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeBinaryWrapper
+, bc
+, libnotify
+, feh
+, grim
+, imagemagick
+, slurp
+, wl-clipboard
+, xcolor
+, waylandSupport ? true
+, x11Support ? true
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "farge";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "sdushantha";
+    repo = "farge";
+    rev = "2ff6669e2350644d4f0b1bd84526efe5eae3c302";
+    hash = "sha256-vCMuFMGcI4D4EzbSsXeNGKNS6nBFkfTcAmSzb9UMArc=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # Ensure the following programs are found within $PATH
+  wrapperPath = lib.makeBinPath ([
+    bc
+    feh
+    #Needed to fix convert: unable to read font `(null)' @ error/annotate.c/RenderFreetype issue
+    (imagemagick.override { ghostscriptSupport = true;})
+    libnotify #Needed for the notify-send function call from the script
+  ] ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
+    ++ lib.optionals x11Support [ xcolor ]);
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -m755 farge $out/bin
+    wrapProgram $out/bin/farge \
+        --prefix PATH : "${finalAttrs.wrapperPath}"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A tool that shows the color value of a given pixel on your screen";
+    homepage = "https://github.com/sdushantha/farge";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jtbx justinlime ];
+    mainProgram = "farge";
+  };
+})
diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
deleted file mode 100644
index 1abffc64e026..000000000000
--- a/pkgs/tools/misc/farge/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeBinaryWrapper
-, bc
-, libnotify
-, feh
-, grim
-, imagemagick
-, slurp
-, wl-clipboard
-, xcolor
-, waylandSupport ? true
-, x11Support ? true
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "farge";
-  version = "1.0.9";
-
-  src = fetchFromGitHub {
-    owner = "sdushantha";
-    repo = "farge";
-    rev = "2ff6669e2350644d4f0b1bd84526efe5eae3c302";
-    hash = "sha256-vCMuFMGcI4D4EzbSsXeNGKNS6nBFkfTcAmSzb9UMArc=";
-  };
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  # Ensure the following programs are found within $PATH
-  wrapperPath = lib.makeBinPath ([
-    bc
-    feh
-    #Needed to fix convert: unable to read font `(null)' @ error/annotate.c/RenderFreetype issue
-    (imagemagick.override { ghostscriptSupport = true;})
-    libnotify #Needed for the notify-send function call from the script
-  ] ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
-    ++ lib.optionals x11Support [ xcolor ]);
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -m755 farge $out/bin
-    wrapProgram $out/bin/farge \
-        --prefix PATH : "${finalAttrs.wrapperPath}"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A tool that shows the color value of a given pixel on your screen";
-    homepage = "https://github.com/sdushantha/farge";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ jtbx justinlime ];
-    mainProgram = "farge";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03769b97d6c5..4d48efaf4a72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8248,8 +8248,6 @@ with pkgs;
 
   faraday-cli = callPackage ../tools/security/faraday-cli { };
 
-  farge = callPackage ../tools/misc/farge { };
-
   fastlane = callPackage ../tools/admin/fastlane { };
 
   fatresize = callPackage ../tools/filesystems/fatresize { };
