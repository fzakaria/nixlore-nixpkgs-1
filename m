From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: build against electron ABI
Date: Tue, 25 Feb 2025 14:23:47 +0000
Message-ID: <385029.patch.65872bc4686c@nixpkgs.nixlore.dev>
In-Reply-To: <385029@nixpkgs.nixlore.dev>
References: <385029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385029/commits/65872bc4686cabbfe1675976da5f562627ebeabf
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index d9bfc7fa42a6..6d903771582b 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  runCommand,
   fetchFromGitHub,
   buildNpmPackage,
   pkg-config,
@@ -31,6 +32,12 @@ let
     rev = "822f8ea833a94fb48cd8e304ef8dc557b67a9f7b";
     hash = "sha256-fum8zLRXb8xW8TwNyelIZVZR6XXsdPHSt1WDo+TX4CU=";
   };
+
+  electron-headers = runCommand "electron-headers" { } ''
+    mkdir -p $out
+    tar -C $out --strip-components=1 -xvf ${electron.headers}
+  '';
+
 in
 buildNpmPackage {
   inherit pname version src;
@@ -47,6 +54,11 @@ buildNpmPackage {
   ];
   buildInputs = [ libsecret ];
 
+  npmFlags = [
+    # keytar needs to be built against electron's ABI
+    "--nodedir=${electron-headers}"
+  ];
+
   buildPhase = ''
     runHook preBuild
 
