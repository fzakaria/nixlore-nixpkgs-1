From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] citrix_workspace: fix vm display crash
Date: Tue, 24 Jun 2025 22:24:49 +0000
Message-ID: <419707.patch.3fb4c89bdf6c@nixpkgs.nixlore.dev>
In-Reply-To: <419707@nixpkgs.nixlore.dev>
References: <419707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419707/commits/3fb4c89bdf6c762eb1ebaabc52331f258bd5b3bd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../networking/remote/citrix-workspace/generic.nix             | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index d7a3050a3f76..e697ea095697 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -34,6 +34,7 @@
   gtk_engines,
   freetype,
   dconf,
+  libGL,
   libpng12,
   libxml2,
   libjpeg,
@@ -185,6 +186,7 @@ stdenv.mkDerivation rec {
     xorg.libXtst
     zlib
     sane-backends
+    libGL
   ];
 
   runtimeDependencies = [
@@ -204,6 +206,7 @@ stdenv.mkDerivation rec {
     xorg.libxcb
     xorg.xprop
     xorg.xdpyinfo
+    libGL
   ];
 
   installPhase =
