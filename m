From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vpp: 24.10 -> 25.02
Date: Tue, 29 Apr 2025 09:55:09 +0000
Message-ID: <402786.patch.fbb2875fe1ac@nixpkgs.nixlore.dev>
In-Reply-To: <402786@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786/commits/fbb2875fe1acb8b9b5afa7679de1b79c3598612c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/vp/vpp/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index d69af5c172a9..296301581582 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -20,10 +20,10 @@
   rdma-core,
   libbpf,
   xdp-tools,
+  writeText,
   enableDpdk ? true,
   enableRdma ? true,
-  # FIXME: broken: af_xdp plugins - no working libbpf found - af_xdp plugin disabled
-  enableAfXdp ? false,
+  enableAfXdp ? true,
 }:
 
 let
@@ -42,23 +42,27 @@ let
     postInstall = "";
     dontDisableStatic = true;
   });
+
+  # in 25.02 only ID seems to be of interest, so keep it simple
+  os-release-fake = writeText "os-release-fake" ''
+    ID=nixos
+  '';
 in
 stdenv.mkDerivation rec {
   pname = "vpp";
-  version = "24.10";
+  version = "25.02";
 
   src = fetchFromGitHub {
     owner = "FDio";
     repo = "vpp";
     rev = "v${version}";
-    hash = "sha256-GcmblIAu/BDbqZRycmnBsHkvzJe07qB2lSfDnO7ZYtg=";
+    hash = "sha256-UDO1mlOEQNCmtR18CCTF+ng5Ms9gfTsnohSygLlPopY=";
   };
 
   postPatch = ''
     patchShebangs scripts/
-    substituteInPlace CMakeLists.txt \
-      --replace "plugins tools/vppapigen tools/g2 tools/perftool cmake pkg" \
-      "plugins tools/vppapigen tools/g2 tools/perftool cmake"
+    substituteInPlace pkg/CMakeLists.txt \
+      --replace-fail "/etc/os-release" "${os-release-fake}"
   '';
 
   preConfigure = ''
