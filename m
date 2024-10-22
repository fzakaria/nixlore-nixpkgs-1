From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xchm: migrate to by-name
Date: Tue, 22 Oct 2024 19:31:22 +0000
Message-ID: <350540.patch.24d499ca282c@nixpkgs.nixlore.dev>
In-Reply-To: <350540@nixpkgs.nixlore.dev>
References: <350540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350540/commits/24d499ca282c70844bf73f23d051279b84dfb01a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xchm/default.nix | 43 -------------------------
 pkgs/by-name/xc/xchm/package.nix        | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 43 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/misc/xchm/default.nix
 create mode 100644 pkgs/by-name/xc/xchm/package.nix

diff --git a/pkgs/applications/misc/xchm/default.nix b/pkgs/applications/misc/xchm/default.nix
deleted file mode 100644
index fe94ac94ba41..000000000000
--- a/pkgs/applications/misc/xchm/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, wxGTK32
-, chmlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xchm";
-  version = "1.37";
-
-  src = fetchFromGitHub {
-    owner = "rzvncj";
-    repo = "xCHM";
-    rev = version;
-    sha256 = "sha256-UMn8ds4nheuYSu0PesxdGoyxyn5AcKq9WByeRUxxx3k=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    wxGTK32
-    chmlib
-  ];
-
-  configureFlags = [ "--with-wx-prefix=${wxGTK32}" ];
-
-  preConfigure = ''
-    export LDFLAGS="$LDFLAGS $(${wxGTK32}/bin/wx-config --libs | sed -e s@-pthread@@) -lwx_gtk3u_aui-3.2"
-  '';
-
-  meta = with lib; {
-    description = "Viewer for Microsoft HTML Help files";
-    homepage = "https://github.com/rzvncj/xCHM";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.linux;
-    mainProgram = "xchm";
-  };
-}
diff --git a/pkgs/by-name/xc/xchm/package.nix b/pkgs/by-name/xc/xchm/package.nix
new file mode 100644
index 000000000000..fe94ac94ba41
--- /dev/null
+++ b/pkgs/by-name/xc/xchm/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, wxGTK32
+, chmlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xchm";
+  version = "1.37";
+
+  src = fetchFromGitHub {
+    owner = "rzvncj";
+    repo = "xCHM";
+    rev = version;
+    sha256 = "sha256-UMn8ds4nheuYSu0PesxdGoyxyn5AcKq9WByeRUxxx3k=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    wxGTK32
+    chmlib
+  ];
+
+  configureFlags = [ "--with-wx-prefix=${wxGTK32}" ];
+
+  preConfigure = ''
+    export LDFLAGS="$LDFLAGS $(${wxGTK32}/bin/wx-config --libs | sed -e s@-pthread@@) -lwx_gtk3u_aui-3.2"
+  '';
+
+  meta = with lib; {
+    description = "Viewer for Microsoft HTML Help files";
+    homepage = "https://github.com/rzvncj/xCHM";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.linux;
+    mainProgram = "xchm";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57b2f2deddc2..3ac6b14eb5f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33564,8 +33564,6 @@ with pkgs;
 
   xchainkeys = callPackage ../tools/X11/xchainkeys { };
 
-  xchm = callPackage ../applications/misc/xchm { };
-
   inherit (xorg) xcompmgr;
 
   x-create-mouse-void = callPackage ../applications/window-managers/x-create-mouse-void { };
