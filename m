From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-thumbnailer: Work around gst-plugins-bad weirdness
Date: Sat, 19 Apr 2025 09:50:51 +0000
Message-ID: <400022.patch.548d3367b756@nixpkgs.nixlore.dev>
In-Reply-To: <400022@nixpkgs.nixlore.dev>
References: <400022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400022/commits/548d3367b756e3d413ed4dc198baf8349cf682dc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index b07f8a7c3c79..4fc545bbaf11 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -131,6 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
       gst-plugins-base
       gst-plugins-good
       gst-plugins-bad
+      # Something seems borked with bad's h264 decoder, add libav as a workaround
+      # https://github.com/NixOS/nixpkgs/issues/399599#issuecomment-2816268226
+      gst-libav
       # maybe add ugly to cover all kinds of formats?
     ]);
 
