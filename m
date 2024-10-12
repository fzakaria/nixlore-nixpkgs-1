From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mavproxy: 1.80.70 -> 1.8.71
Date: Sat, 12 Oct 2024 00:56:44 +0000
Message-ID: <348020.patch.4d70ac234b07@nixpkgs.nixlore.dev>
In-Reply-To: <348020@nixpkgs.nixlore.dev>
References: <348020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348020/commits/4d70ac234b07c7e9bcd597a11ca5b40c3d48cd1a
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ArduPilot/MAVProxy/releases/tag/v1.8.71
---
 .../science/robotics/mavproxy/default.nix     | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
index e36b3d62b696..86afe4e5ffdb 100644
--- a/pkgs/applications/science/robotics/mavproxy/default.nix
+++ b/pkgs/applications/science/robotics/mavproxy/default.nix
@@ -1,14 +1,28 @@
-{ stdenv, lib, buildPythonApplication, fetchPypi, lxml, matplotlib, numpy
-, opencv4, pymavlink, pyserial, setuptools, wxpython, billiard
-, gnureadline }:
+{ stdenv
+, lib
+, buildPythonApplication
+, fetchFromGitHub
+, lxml
+, matplotlib
+, numpy
+, opencv4
+, pymavlink
+, pyserial
+, setuptools
+, wxpython
+, billiard
+, gnureadline
+}:
 
 buildPythonApplication rec {
   pname = "MAVProxy";
-  version = "1.8.70";
+  version = "1.8.71";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-U5K+0lxJbBvwETnJ3MTMkk47CMOSlJBeFrCLHW9OSh8=";
+  src = fetchFromGitHub {
+    owner = "ArduPilot";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-A7tqV1kBCSuWHJUTdUZGcPY/r7X1edGZs6xDctpMbMI=";
   };
 
   postPatch = ''
