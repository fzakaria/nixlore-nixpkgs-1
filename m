From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cplay-ng: 5.2.0 -> 5.3.1
Date: Mon, 18 Nov 2024 22:05:47 +0000
Message-ID: <357093.patch.fd17f3cd76eb@nixpkgs.nixlore.dev>
In-Reply-To: <357093@nixpkgs.nixlore.dev>
References: <357093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357093/commits/fd17f3cd76eb7299002798f142a2470dc6854aae
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xi/cplay-ng/compare/5.2.0...5.3.1
---
 pkgs/by-name/cp/cplay-ng/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
index caecd35bed18..f5eca1896672 100644
--- a/pkgs/by-name/cp/cplay-ng/package.nix
+++ b/pkgs/by-name/cp/cplay-ng/package.nix
@@ -8,19 +8,25 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cplay-ng";
-  version = "5.2.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "xi";
     repo = "cplay-ng";
     rev = version;
-    hash = "sha256-M9WpB59AWSaGMnGrO37Fc+7O6pVBc2BDAv/BGlPmo8E=";
+    hash = "sha256-6mphhoLDkGZ2r+elzLlPl3B8fNz3loqrQB8x8276AHI=";
   };
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  pyproject = true;
+
   postInstall = ''
     wrapProgram $out/bin/cplay-ng \
       --prefix PATH : ${lib.makeBinPath [ mpv pulseaudio ]}
