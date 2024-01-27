From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] spotify-cli: move to pkgs/by-name hierarchy
Date: Sat, 27 Jan 2024 20:22:41 +0000
Message-ID: <284327.patch.033d82240799@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/033d82240799571c7a4fd8097721c57107f5379b
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/spotify-cli/default.nix             | 32 -------------------
 pkgs/by-name/sp/spotify-cli/package.nix       | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++---
 3 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/audio/spotify-cli/default.nix
 create mode 100644 pkgs/by-name/sp/spotify-cli/package.nix

diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
deleted file mode 100644
index 28ee092c8d98..000000000000
--- a/pkgs/applications/audio/spotify-cli/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub, buildPythonPackage }:
-
-buildPythonPackage rec {
-  pname = "spotify-cli";
-  version = "0.3.12";
-
-  src = fetchFromGitHub {
-    owner = "ledesmablt";
-    repo = pname;
-    rev = "8e0ad476079a722a39dd2072195c6b4562d18a4d";
-    sha256 = "sha256-KSlv+O1XQPFrRyxx8/+lCzWryp+9aXpB5CvhEM9w1wA=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    click
-    inquirerpy
-    tabulate
-  ];
-
-  preBuild = ''
-    export RELEASE_VERSION=${version}
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Control Spotify playback on any device through the command line.";
-    homepage = "https://github.com/ledesmablt/spotify-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ andreivolt ];
-  };
-}
diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
new file mode 100644
index 000000000000..28ee092c8d98
--- /dev/null
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -0,0 +1,32 @@
+{ lib, python3Packages, fetchFromGitHub, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "spotify-cli";
+  version = "0.3.12";
+
+  src = fetchFromGitHub {
+    owner = "ledesmablt";
+    repo = pname;
+    rev = "8e0ad476079a722a39dd2072195c6b4562d18a4d";
+    sha256 = "sha256-KSlv+O1XQPFrRyxx8/+lCzWryp+9aXpB5CvhEM9w1wA=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    inquirerpy
+    tabulate
+  ];
+
+  preBuild = ''
+    export RELEASE_VERSION=${version}
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Control Spotify playback on any device through the command line.";
+    homepage = "https://github.com/ledesmablt/spotify-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ andreivolt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0e2a2f77989..6197893c2573 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13483,6 +13483,10 @@ with pkgs;
 
   spotdl = callPackage ../tools/audio/spotdl { };
 
+  spotify-cli = callPackage ../by-name/sp/spotify-cli/package.nix {
+    inherit (python3Packages) buildPythonPackage;
+  };
+
   squashfsTools = callPackage ../tools/filesystems/squashfs { };
 
   squashfs-tools-ng = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/squashfs-tools-ng { };
@@ -32564,10 +32568,6 @@ with pkgs;
 
   spot = callPackage ../applications/audio/spot { };
 
-  spotify-cli = callPackage ../applications/audio/spotify-cli {
-    inherit (python3Packages) buildPythonPackage;
-  };
-
   spotify-cli-linux = callPackage ../applications/audio/spotify-cli-linux { };
 
   spotifyd = callPackage ../applications/audio/spotifyd {
