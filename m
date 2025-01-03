From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piston-cli: 1.4.3 -> 1.5.0
Date: Fri, 03 Jan 2025 20:24:08 +0000
Message-ID: <370707.patch.8137c4bf0f05@nixpkgs.nixlore.dev>
In-Reply-To: <370707@nixpkgs.nixlore.dev>
References: <370707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370707/commits/8137c4bf0f05b634efa7b03e94c2874028bb41b5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piston-cli/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
index f5ac2cf200b6..91c7a2b798fd 100644
--- a/pkgs/by-name/pi/piston-cli/package.nix
+++ b/pkgs/by-name/pi/piston-cli/package.nix
@@ -7,21 +7,25 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "piston-cli";
-  version = "1.4.3";
+  version = "1.5.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "qvDGVJcaMXUajdUQWl4W1dost8k0PsS9XX/o8uQrtfY=";
+    sha256 = "sha256-YzQo22/63IJ78Y7pqk7W1galI+HNk7gIodiDlHwNllY=";
   };
 
   propagatedBuildInputs = with python3Packages; [
-    rich
+    appdirs
+    click
+    coloredlogs
+    more-itertools
     prompt-toolkit
-    requests
     pygments
     pyyaml
-    more-itertools
+    requests
+    requests-cache
+    rich
   ];
 
   checkPhase = ''
