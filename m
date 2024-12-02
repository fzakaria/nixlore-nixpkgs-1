From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyfetch: include pciutils as a dependency
Date: Mon, 02 Dec 2024 23:53:08 +0000
Message-ID: <361261.patch.143952b7d307@nixpkgs.nixlore.dev>
In-Reply-To: <361261@nixpkgs.nixlore.dev>
References: <361261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361261/commits/143952b7d30743ebcd508448ea400b589c3a3316
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/361249
---
 pkgs/by-name/hy/hyfetch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index e88178b7880e..49c8cf248af4 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  pciutils,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "hyfetch";
@@ -30,6 +31,11 @@ python3Packages.buildPythonApplication rec {
     "hyfetch"
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/neowofetch \
+      --prefix PATH : ${lib.makeBinPath [ pciutils ]}
+  '';
+
   meta = {
     description = "neofetch with pride flags <3";
     longDescription = ''
