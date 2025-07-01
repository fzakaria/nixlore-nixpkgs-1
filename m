From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: replace use of system mkdir, ln, and sh binaries
Date: Tue, 01 Jul 2025 07:47:13 +0000
Message-ID: <421414.patch.981e563eb817@nixpkgs.nixlore.dev>
In-Reply-To: <421414@nixpkgs.nixlore.dev>
References: <421414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421414/commits/981e563eb817dfea6c8dc0d0ed0ca3b6b7490385
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild fails with the sandbox enabled on projects that invoke the MkDir
or SymLink build commands, or shell script build phases. Replace the use
of the system mkdir, ln, and sh binaries with the versions included in
stdenv.
---
 pkgs/by-name/xc/xcbuild/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index cec703c5a6be..7a4882306a6c 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -92,6 +92,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace Libraries/pbxbuild/Sources/Tool/TouchResolver.cpp \
       --replace-fail "/usr/bin/touch" "touch"
+    substituteInPlace Libraries/pbxbuild/Sources/Tool/MakeDirectoryResolver.cpp \
+      --replace-fail "/bin/mkdir" "mkdir"
+    substituteInPlace Libraries/pbxbuild/Sources/Tool/SymlinkResolver.cpp \
+      --replace-fail "/bin/ln" "ln"
+    substituteInPlace Libraries/pbxbuild/Sources/Tool/ScriptResolver.cpp \
+      --replace-fail "/bin/sh" "sh"
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # Fix build on gcc-13 due to missing includes
