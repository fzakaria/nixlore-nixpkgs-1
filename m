From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] callaudiod: migrate to by-name
Date: Fri, 16 Aug 2024 16:11:21 +0000
Message-ID: <335149.patch.100e90692a14@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/100e90692a142d5ed505512ab818be69d3b4e9b3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/callaudiod/default.nix | 45 -------------------
 pkgs/by-name/ca/callaudiod/package.nix        | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/audio/callaudiod/default.nix
 create mode 100644 pkgs/by-name/ca/callaudiod/package.nix

diff --git a/pkgs/applications/audio/callaudiod/default.nix b/pkgs/applications/audio/callaudiod/default.nix
deleted file mode 100644
index f014756ba934..000000000000
--- a/pkgs/applications/audio/callaudiod/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, glib
-, alsa-lib
-, libpulseaudio
-}:
-
-stdenv.mkDerivation rec {
-  pname = "callaudiod";
-  version = "0.1.10";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.com";
-    owner = "mobian1";
-    repo = pname;
-    rev = version;
-    hash = "sha256-gc66XrrFyhF1TvrDECBfGQc+MiDtqZPxdCn0S/43XQU=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    glib
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libpulseaudio
-    glib
-  ];
-
-  meta = with lib; {
-    description = "Daemon for dealing with audio routing during phone calls";
-    homepage = "https://gitlab.com/mobian1/callaudiod";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ca/callaudiod/package.nix b/pkgs/by-name/ca/callaudiod/package.nix
new file mode 100644
index 000000000000..f014756ba934
--- /dev/null
+++ b/pkgs/by-name/ca/callaudiod/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, glib
+, alsa-lib
+, libpulseaudio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "callaudiod";
+  version = "0.1.10";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "mobian1";
+    repo = pname;
+    rev = version;
+    hash = "sha256-gc66XrrFyhF1TvrDECBfGQc+MiDtqZPxdCn0S/43XQU=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libpulseaudio
+    glib
+  ];
+
+  meta = with lib; {
+    description = "Daemon for dealing with audio routing during phone calls";
+    homepage = "https://gitlab.com/mobian1/callaudiod";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c26167e3528..000d48f02d3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3462,8 +3462,6 @@ with pkgs;
 
   calcure = callPackage ../applications/misc/calcure { };
 
-  callaudiod = callPackage ../applications/audio/callaudiod { };
-
   castopod = callPackage ../applications/audio/castopod { };
 
   calls = callPackage ../applications/networking/calls { };
