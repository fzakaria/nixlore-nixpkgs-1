From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpwgraph: enable Wayland
Date: Tue, 31 Oct 2023 15:26:35 +0000
Message-ID: <264604.patch.0237ab41b778@nixpkgs.nixlore.dev>
In-Reply-To: <264604@nixpkgs.nixlore.dev>
References: <264604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264604/commits/0237ab41b7787c1aa4affacd323641a6fef9d4c0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only effect this change has is preventing qpwgraph from setting
QT_QPA_PLATFORM=xcb to force X11.
---
 pkgs/applications/audio/qpwgraph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
index 01d35ba2597f..cba8151b6e2f 100644
--- a/pkgs/applications/audio/qpwgraph/default.nix
+++ b/pkgs/applications/audio/qpwgraph/default.nix
@@ -19,6 +19,8 @@ mkDerivation rec {
 
   buildInputs = [ alsa-lib pipewire ];
 
+  cmakeFlags = [ "-DCONFIG_WAYLAND=ON" ];
+
   meta = with lib; {
     description = "Qt graph manager for PipeWire, similar to QjackCtl.";
     longDescription = ''
