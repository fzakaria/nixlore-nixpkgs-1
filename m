From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mydumper: 0.17.0-1 -> 0.17.1-1
Date: Tue, 07 Jan 2025 12:44:05 +0000
Message-ID: <371781.patch.fb765b2ef5fe@nixpkgs.nixlore.dev>
In-Reply-To: <371781@nixpkgs.nixlore.dev>
References: <371781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371781/commits/fb765b2ef5fe66888bf364eed77b3f2ad38e6ab3
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 673b0fb56b4b..ed5c58ef4d58 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mydumper";
-  version = "0.17.0-1";
+  version = "0.17.1-1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-ZLLctIBbw95iQ1LpBEGZBNlBxQy2oyductmOQXckN2Q=";
+    hash = "sha256-PidivIe9zzLeRpn9ECfF6qVmkP/Xd+6kIYQXo64V9fM=";
     # as of mydumper v0.16.5-1, mydumper extracted its docs into a submodule
     fetchSubmodules = true;
   };
@@ -45,8 +45,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    # for docs
     sphinx
     python3Packages.furo
+    python3Packages.sphinx-copybutton
+    python3Packages.sphinx-inline-tabs
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
