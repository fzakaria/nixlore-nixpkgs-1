From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/peertube: fix aarch64 build
Date: Thu, 10 Jul 2025 13:46:52 +0000
Message-ID: <424059.patch.09853d460286@nixpkgs.nixlore.dev>
In-Reply-To: <424059@nixpkgs.nixlore.dev>
References: <424059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424059/commits/09853d460286dbba3688d429c47541f07f0d3743
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 2a676fd06673..2ec2c6f4d014 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -422,7 +422,7 @@ in
             };
           };
         };
-        video_transcription = {
+        video_transcription = lib.mkIf (!pkgs.stdenv.hostPlatform.isAarch64) {
           engine = lib.mkDefault "whisper-ctranslate2";
           engine_path = lib.mkDefault (lib.getExe pkgs.whisper-ctranslate2);
         };
