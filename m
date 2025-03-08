From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-studio-plugins.obs-hyperion: fix build
Date: Sat, 08 Mar 2025 14:35:58 +0000
Message-ID: <388225.patch.4b64906ce933@nixpkgs.nixlore.dev>
In-Reply-To: <388225@nixpkgs.nixlore.dev>
References: <388225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388225/commits/4b64906ce933cf038dd62ea2eb1112cda76a78cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-hyperion/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
index d7cb122e8354..ee34343c275f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation rec {
     "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
   ];
 
+  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
+
   preConfigure = ''
     rm -rf external/flatbuffers
   '';
