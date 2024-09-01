From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chirp: migrate to by-name
Date: Sun, 01 Sep 2024 07:14:34 +0000
Message-ID: <338754.patch.6ddbfadefcc0@nixpkgs.nixlore.dev>
In-Reply-To: <338754@nixpkgs.nixlore.dev>
References: <338754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338754/commits/6ddbfadefcc01e57209baaf88e1f31c265325ad0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 54 -----------------------
 pkgs/by-name/ch/chirp/package.nix         | 54 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 54 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/radio/chirp/default.nix
 create mode 100644 pkgs/by-name/ch/chirp/package.nix

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
deleted file mode 100644
index 934b96e2ba85..000000000000
--- a/pkgs/applications/radio/chirp/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, fetchFromGitHub
-, writeShellScript
-, glib
-, gsettings-desktop-schemas
-, python3
-, unstableGitUpdater
-, wrapGAppsHook3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "chirp";
-  version = "0.4.0-unstable-2024-08-31";
-
-  src = fetchFromGitHub {
-    owner = "kk7ds";
-    repo = "chirp";
-    rev = "fddaaa00e3baa3c4e854ab88ab46fd3b4ced3a62";
-    hash = "sha256-KPdv8E0ZaLK49H2Q749UaLYIXdiplIKTrbkD7+KTAYg=";
-  };
-  buildInputs = [
-    glib
-    gsettings-desktop-schemas
-  ];
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
-  propagatedBuildInputs = with python3.pkgs; [
-    future
-    pyserial
-    requests
-    six
-    suds
-    wxpython
-    yattag
-  ];
-
-  # "running build_ext" fails with no output
-  doCheck = false;
-
-  passthru.updateScript = unstableGitUpdater {
-    tagConverter = writeShellScript "chirp-tag-converter.sh" ''
-      sed -e 's/^release_//g' -e 's/_/./g'
-    '';
-  };
-
-  meta = with lib; {
-    description = "Free, open-source tool for programming your amateur radio";
-    homepage = "https://chirp.danplanet.com/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ emantor wrmilling ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
new file mode 100644
index 000000000000..934b96e2ba85
--- /dev/null
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, writeShellScript
+, glib
+, gsettings-desktop-schemas
+, python3
+, unstableGitUpdater
+, wrapGAppsHook3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "chirp";
+  version = "0.4.0-unstable-2024-08-31";
+
+  src = fetchFromGitHub {
+    owner = "kk7ds";
+    repo = "chirp";
+    rev = "fddaaa00e3baa3c4e854ab88ab46fd3b4ced3a62";
+    hash = "sha256-KPdv8E0ZaLK49H2Q749UaLYIXdiplIKTrbkD7+KTAYg=";
+  };
+  buildInputs = [
+    glib
+    gsettings-desktop-schemas
+  ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+  propagatedBuildInputs = with python3.pkgs; [
+    future
+    pyserial
+    requests
+    six
+    suds
+    wxpython
+    yattag
+  ];
+
+  # "running build_ext" fails with no output
+  doCheck = false;
+
+  passthru.updateScript = unstableGitUpdater {
+    tagConverter = writeShellScript "chirp-tag-converter.sh" ''
+      sed -e 's/^release_//g' -e 's/_/./g'
+    '';
+  };
+
+  meta = with lib; {
+    description = "Free, open-source tool for programming your amateur radio";
+    homepage = "https://chirp.danplanet.com/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ emantor wrmilling ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1352af0af5c4..3c65b57cc193 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29173,10 +29173,6 @@ with pkgs;
 
   chatty = callPackage ../applications/networking/instant-messengers/chatty { };
 
-  chirp = callPackage ../applications/radio/chirp {
-    python3 = python311;
-  };
-
   browsh = callPackage ../applications/networking/browsers/browsh { };
 
   brotab = callPackage ../tools/misc/brotab {
