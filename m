From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidyPackages.mopidy-ytmusic: relax client libraries versions
Date: Mon, 11 Dec 2023 18:45:02 +0000
Message-ID: <273613.patch.e009c81e770b@nixpkgs.nixlore.dev>
In-Reply-To: <273613@nixpkgs.nixlore.dev>
References: <273613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273613/commits/e009c81e770be6dfbc9fe61ed9c28b404047d254
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/audio/mopidy/ytmusic.nix | 30 ++++++++--------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index d09bc6c8dde6..e859ed432ad4 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -1,36 +1,26 @@
 { lib
-, python3
-, fetchPypi
+, pythonPackages
 , mopidy
 }:
 
-let
-  python = python3.override {
-    packageOverrides = self: super: {
-      ytmusicapi = super.ytmusicapi.overridePythonAttrs (old: rec {
-        version = "0.25.1";
-        src = fetchPypi {
-          inherit (old) pname;
-          inherit version;
-          hash = "sha256-uc/fgDetSYaCRzff0SzfbRhs3TaKrfE2h6roWkkj8yQ=";
-        };
-      });
-    };
-  };
-in python.pkgs.buildPythonApplication rec {
+pythonPackages.buildPythonPackage rec {
   pname = "mopidy-ytmusic";
   version = "0.3.8";
 
-  src = fetchPypi {
+  src = pythonPackages.fetchPypi {
     inherit version;
     pname = "mopidy_ytmusic";
     sha256 = "6b4d8ff9c477dbdd30d0259a009494ebe104cad3f8b37241ae503e5bce4ec2e8";
   };
 
+  nativeBuildInputs = [ pythonPackages.pythonRelaxDepsHook ];
+
+  pythonRelaxDeps = [ "ytmusicapi" "pytube" ];
+
   propagatedBuildInputs = [
-    (mopidy.override { pythonPackages = python.pkgs; })
-    python.pkgs.ytmusicapi
-    python.pkgs.pytube
+    mopidy
+    pythonPackages.ytmusicapi
+    pythonPackages.pytube
   ];
 
   pythonImportsCheck = [ "mopidy_ytmusic" ];
