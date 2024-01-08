From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sx: migrate to by-name
Date: Mon, 08 Jan 2024 12:29:11 +0000
Message-ID: <279595.patch.ba9e28d96cfe@nixpkgs.nixlore.dev>
In-Reply-To: <279595@nixpkgs.nixlore.dev>
References: <279595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279595/commits/ba9e28d96cfe5bfe3a777325d61eac5c1db1dcfd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sx/package.nix  | 40 +++++++++++++++++++++++++++++++++
 pkgs/tools/X11/sx/default.nix   | 40 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/sx/sx/package.nix
 delete mode 100644 pkgs/tools/X11/sx/default.nix

diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
new file mode 100644
index 000000000000..d408af8245bc
--- /dev/null
+++ b/pkgs/by-name/sx/sx/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, patsh
+, xorg
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "sx";
+  version = "2.1.7";
+
+  src = fetchFromGitHub {
+    owner = "earnestly";
+    repo = pname;
+    rev = version;
+    sha256 = "0xv15m30nhcknasqiybj5wwf7l91q4a4jf6xind8x5x00c6br6nl";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  nativeBuildInputs = [ patsh ];
+
+  buildInputs = [
+    xorg.xauth
+    xorg.xorgserver
+  ];
+
+  postInstall = ''
+    patsh -f $out/bin/sx -s ${builtins.storeDir}
+  '';
+
+  meta = with lib; {
+    description = "Simple alternative to both xinit and startx for starting a Xorg server";
+    homepage = "https://github.com/earnestly/sx";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ figsoda thiagokokada ];
+    mainProgram = "sx";
+  };
+}
diff --git a/pkgs/tools/X11/sx/default.nix b/pkgs/tools/X11/sx/default.nix
deleted file mode 100644
index d408af8245bc..000000000000
--- a/pkgs/tools/X11/sx/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, patsh
-, xorg
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "sx";
-  version = "2.1.7";
-
-  src = fetchFromGitHub {
-    owner = "earnestly";
-    repo = pname;
-    rev = version;
-    sha256 = "0xv15m30nhcknasqiybj5wwf7l91q4a4jf6xind8x5x00c6br6nl";
-  };
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  nativeBuildInputs = [ patsh ];
-
-  buildInputs = [
-    xorg.xauth
-    xorg.xorgserver
-  ];
-
-  postInstall = ''
-    patsh -f $out/bin/sx -s ${builtins.storeDir}
-  '';
-
-  meta = with lib; {
-    description = "Simple alternative to both xinit and startx for starting a Xorg server";
-    homepage = "https://github.com/earnestly/sx";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ figsoda thiagokokada ];
-    mainProgram = "sx";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a0095f6243..7df5e4dc2092 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13693,8 +13693,6 @@ with pkgs;
 
   squeekboard = callPackage ../applications/accessibility/squeekboard { };
 
-  sx = callPackage ../tools/X11/sx { };
-
   systemdgenie = libsForQt5.callPackage ../applications/system/systemdgenie { };
 
   t = callPackage ../tools/misc/t { };
