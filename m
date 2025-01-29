From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
Date: Wed, 29 Jan 2025 18:44:26 +0000
Message-ID: <377792.patch.4508c724111a@nixpkgs.nixlore.dev>
In-Reply-To: <377792@nixpkgs.nixlore.dev>
References: <377792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377792/commits/4508c724111a5940f169e94438c8dfb2f7b53c52
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 .../obs-studio/plugins/advanced-scene-switcher/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index dbc7a2605854..871b0921ee47 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
 
   # PipeWire support currently disabled in libremidi dependency.
   # see https://github.com/NixOS/nixpkgs/pull/374469
-  cmakeFlags = [ "-DLIBREMIDI_NO_PIPEWIRE=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "LIBREMIDI_NO_PIPEWIRE" true) ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow -Wno-error=deprecated-declarations";
 
