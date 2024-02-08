From: "Lucas Satabin" <lucas.satabin@gnieh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.waveform: fix data directory
Date: Thu, 08 Feb 2024 21:15:27 +0000
Message-ID: <287312.patch.b4338acf4ce9@nixpkgs.nixlore.dev>
In-Reply-To: <287312@nixpkgs.nixlore.dev>
References: <287312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287312/commits/b4338acf4ce90a08d44437e41cdb1419c4a55ed2
X-GitHub-Login: satabin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the plugin requires data to be in
$out/share/obs/obs-plugins/waveform for OBS to find locales and shader
files.
---
 .../video/obs-studio/plugins/waveform/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix b/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
index ff5c52380de7..8556b3b9c25b 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
@@ -22,9 +22,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   postFixup = ''
-    mkdir $out/lib $out/share
+    mkdir -p $out/lib $out/share/obs/obs-plugins
     mv $out/${pname}/bin/64bit $out/lib/obs-plugins
-    mv $out/${pname}/data $out/share/obs
+    mv $out/${pname}/data $out/share/obs/obs-plugins/${pname}
     rm -rf $out/${pname}
   '';
 
