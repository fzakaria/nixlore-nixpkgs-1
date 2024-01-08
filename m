From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lshw: migrate to by-name
Date: Mon, 08 Jan 2024 12:21:36 +0000
Message-ID: <279592.patch.61c34fe142fd@nixpkgs.nixlore.dev>
In-Reply-To: <279592@nixpkgs.nixlore.dev>
References: <279592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279592/commits/61c34fe142fda3b69fac1ad5ce823548ca9ffe3c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lshw/package.nix   | 54 ++++++++++++++++++++++++++++++
 pkgs/tools/system/lshw/default.nix | 54 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ls/lshw/package.nix
 delete mode 100644 pkgs/tools/system/lshw/default.nix

diff --git a/pkgs/by-name/ls/lshw/package.nix b/pkgs/by-name/ls/lshw/package.nix
new file mode 100644
index 000000000000..5a6318ea4c21
--- /dev/null
+++ b/pkgs/by-name/ls/lshw/package.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, hwdata
+, gtk2
+, pkg-config
+, gettext
+, sqlite # compile GUI
+, withGUI ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lshw";
+  # FIXME: when switching to a stable release:
+  # Fix repology.org by not including the prefixed B, otherwise the `pname` attr
+  # gets filled as `lshw-B.XX.XX` in `nix-env --query --available --attr nixpkgs.lshw --meta`
+  # See https://github.com/NixOS/nix/pull/4463 for a definitive fix
+  version = "unstable-2023-03-20";
+
+  src = fetchFromGitHub {
+    owner = "lyonel";
+    repo = pname;
+    rev = "b4e067307906ec6f277cce5c8a882f5edd03cbbc";
+    #rev = "B.${version}";
+    sha256 = "sha256-ahdaQeYZEFCVxwAMJPMB9bfo3ndIiqFyM6OghXwtm1A=";
+  };
+
+  nativeBuildInputs = [ pkg-config gettext ];
+
+  buildInputs = [ hwdata ]
+    ++ lib.optionals withGUI [ gtk2 sqlite ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "VERSION=${src.rev}"
+  ];
+
+  buildFlags = [ "all" ] ++ lib.optional withGUI "gui";
+
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isStatic [ "fortify" ];
+
+  installTargets = [ "install" ] ++ lib.optional withGUI "install-gui";
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://ezix.org/project/wiki/HardwareLiSter";
+    description = "Provide detailed information on the hardware configuration of the machine";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ thiagokokada ];
+    platforms = platforms.linux;
+    mainProgram = "lshw";
+  };
+}
diff --git a/pkgs/tools/system/lshw/default.nix b/pkgs/tools/system/lshw/default.nix
deleted file mode 100644
index 5a6318ea4c21..000000000000
--- a/pkgs/tools/system/lshw/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, hwdata
-, gtk2
-, pkg-config
-, gettext
-, sqlite # compile GUI
-, withGUI ? false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lshw";
-  # FIXME: when switching to a stable release:
-  # Fix repology.org by not including the prefixed B, otherwise the `pname` attr
-  # gets filled as `lshw-B.XX.XX` in `nix-env --query --available --attr nixpkgs.lshw --meta`
-  # See https://github.com/NixOS/nix/pull/4463 for a definitive fix
-  version = "unstable-2023-03-20";
-
-  src = fetchFromGitHub {
-    owner = "lyonel";
-    repo = pname;
-    rev = "b4e067307906ec6f277cce5c8a882f5edd03cbbc";
-    #rev = "B.${version}";
-    sha256 = "sha256-ahdaQeYZEFCVxwAMJPMB9bfo3ndIiqFyM6OghXwtm1A=";
-  };
-
-  nativeBuildInputs = [ pkg-config gettext ];
-
-  buildInputs = [ hwdata ]
-    ++ lib.optionals withGUI [ gtk2 sqlite ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "VERSION=${src.rev}"
-  ];
-
-  buildFlags = [ "all" ] ++ lib.optional withGUI "gui";
-
-  hardeningDisable = lib.optionals stdenv.hostPlatform.isStatic [ "fortify" ];
-
-  installTargets = [ "install" ] ++ lib.optional withGUI "install-gui";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://ezix.org/project/wiki/HardwareLiSter";
-    description = "Provide detailed information on the hardware configuration of the machine";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ thiagokokada ];
-    platforms = platforms.linux;
-    mainProgram = "lshw";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a0095f6243..bb7ebf389035 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10686,8 +10686,6 @@ with pkgs;
   # former a lower priority than Nettle.
   lsh = lowPrio (callPackage ../tools/networking/lsh { });
 
-  lshw = callPackage ../tools/system/lshw { };
-
   lunatic = callPackage ../development/interpreters/lunatic { };
 
   lux = callPackage ../tools/video/lux { };
