From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pat: move to pkg/by-name
Date: Sat, 26 Oct 2024 19:33:02 +0000
Message-ID: <351515.patch.e207c5df2fb1@nixpkgs.nixlore.dev>
In-Reply-To: <351515@nixpkgs.nixlore.dev>
References: <351515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351515/commits/e207c5df2fb1d9d0043eef52fc344faba5017e4c
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/pat/default.nix | 46 -------------------------
 pkgs/by-name/pa/pat/package.nix         | 46 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/radio/pat/default.nix
 create mode 100644 pkgs/by-name/pa/pat/package.nix

diff --git a/pkgs/applications/radio/pat/default.nix b/pkgs/applications/radio/pat/default.nix
deleted file mode 100644
index 1f1140e5fd4b..000000000000
--- a/pkgs/applications/radio/pat/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, libax25
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "pat";
-  version = "0.15.1";
-
-  src = fetchFromGitHub {
-    owner = "la5nta";
-    repo = "pat";
-    rev = "v${version}";
-    hash = "sha256-wNWqqGc4mf3z0ejMpU+jWhqCbjNJ2b6+pbBjDYKwKK8=";
-  };
-
-  vendorHash = "sha256-m5yb6+TfRApw0ZROx9ZA3RPiKV+1DHo/73CNQpIfMlU=";
-
-  ldflags = [ "-s" "-w" ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux [ libax25 ];
-
-  # Needed by wl2k-go go module for libax25 to include support for Linux' AX.25 stack by linking against libax25.
-  # ref: https://github.com/la5nta/wl2k-go/blob/abe3ae5bf6a2eec670a21672d461d1c3e1d4c2f3/transport/ax25/ax25.go#L11-L17
-  tags = lib.optionals stdenv.hostPlatform.isLinux [ "libax25" ];
-
-  postInstall = ''
-    installManPage man/pat-configure.1 man/pat.1
-  '';
-
-  meta = with lib; {
-    description = "Pat is a cross platform Winlink client written in Go";
-    homepage = "https://getpat.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotemup sarcasticadmin ];
-    platforms = platforms.unix;
-    mainProgram = "pat";
-  };
-}
diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
new file mode 100644
index 000000000000..1f1140e5fd4b
--- /dev/null
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, libax25
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "pat";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "la5nta";
+    repo = "pat";
+    rev = "v${version}";
+    hash = "sha256-wNWqqGc4mf3z0ejMpU+jWhqCbjNJ2b6+pbBjDYKwKK8=";
+  };
+
+  vendorHash = "sha256-m5yb6+TfRApw0ZROx9ZA3RPiKV+1DHo/73CNQpIfMlU=";
+
+  ldflags = [ "-s" "-w" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux [ libax25 ];
+
+  # Needed by wl2k-go go module for libax25 to include support for Linux' AX.25 stack by linking against libax25.
+  # ref: https://github.com/la5nta/wl2k-go/blob/abe3ae5bf6a2eec670a21672d461d1c3e1d4c2f3/transport/ax25/ax25.go#L11-L17
+  tags = lib.optionals stdenv.hostPlatform.isLinux [ "libax25" ];
+
+  postInstall = ''
+    installManPage man/pat-configure.1 man/pat.1
+  '';
+
+  meta = with lib; {
+    description = "Pat is a cross platform Winlink client written in Go";
+    homepage = "https://getpat.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dotemup sarcasticadmin ];
+    platforms = platforms.unix;
+    mainProgram = "pat";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c35b950a6813..2c62d7654eae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29872,8 +29872,6 @@ with pkgs;
 
   passky-desktop = callPackage ../applications/misc/passky-desktop { };
 
-  pat = callPackage ../applications/radio/pat { };
-
   pinboard = with python3Packages; toPythonApplication pinboard;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
