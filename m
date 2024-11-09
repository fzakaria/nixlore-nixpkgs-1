From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-xdist: change pytestFlagsArray in preCheck hook
Date: Sat, 09 Nov 2024 15:11:39 +0000
Message-ID: <354791.patch.457241dab4b6@nixpkgs.nixlore.dev>
In-Reply-To: <354791@nixpkgs.nixlore.dev>
References: <354791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354791/commits/457241dab4b6e9423009d2bd9c1db6fbcaef209a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to depend on bash eval in pytestFlagsArray to be able to
remove it, thus move it to bash code in preCheck.
---
 pkgs/development/python-modules/pytest-xdist/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
index 555c84031144..972d0bdf23c7 100644
--- a/pkgs/development/python-modules/pytest-xdist/default.nix
+++ b/pkgs/development/python-modules/pytest-xdist/default.nix
@@ -45,10 +45,10 @@ buildPythonPackage rec {
     setproctitle = [ setproctitle ];
   };
 
-  pytestFlagsArray = [
-    # pytest can already use xdist at this point
-    "--numprocesses=$NIX_BUILD_CORES"
-  ];
+  # pytest can already use xdist at this point
+  preCheck = ''
+    appendToVar pytestFlagsArray "--numprocesses=$NIX_BUILD_CORES"
+  '';
 
   # access file system
   disabledTests = [
