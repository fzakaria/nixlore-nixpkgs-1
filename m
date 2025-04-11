From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/music-assistant: fix zeroconf race condition
Date: Fri, 11 Apr 2025 09:00:13 +0000
Message-ID: <397893.patch.df816b0243f4@nixpkgs.nixlore.dev>
In-Reply-To: <397893@nixpkgs.nixlore.dev>
References: <397893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397893/commits/df816b0243f403ac1e67f4c1fed91a677d5351b0
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index aaabe5c3ac4c..338354681adb 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -70,6 +70,8 @@ in
       documentation = [ "https://music-assistant.io" ];
 
       wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
 
       environment = {
         HOME = "/var/lib/music-assistant";
