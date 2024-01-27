From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] spotify-cli: init at 0.3.12
Date: Sat, 27 Jan 2024 20:22:39 +0000
Message-ID: <284327.patch.cd8df8590541@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/cd8df8590541357b879c73ea854671c3c819d374
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/spotify-cli/default.nix             | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/audio/spotify-cli/default.nix

diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
new file mode 100644
index 000000000000..81678734e22c
--- /dev/null
+++ b/pkgs/applications/audio/spotify-cli/default.nix
@@ -0,0 +1,31 @@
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
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c25c85f04cdf..c0e2a2f77989 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32564,6 +32564,10 @@ with pkgs;
 
   spot = callPackage ../applications/audio/spot { };
 
+  spotify-cli = callPackage ../applications/audio/spotify-cli {
+    inherit (python3Packages) buildPythonPackage;
+  };
+
   spotify-cli-linux = callPackage ../applications/audio/spotify-cli-linux { };
 
   spotifyd = callPackage ../applications/audio/spotifyd {
