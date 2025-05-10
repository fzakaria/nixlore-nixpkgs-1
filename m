From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/music-assistant: wait for network-online.target
Date: Sat, 10 May 2025 03:16:24 +0000
Message-ID: <405770.patch.8fc7c1593dd5@nixpkgs.nixlore.dev>
In-Reply-To: <405770@nixpkgs.nixlore.dev>
References: <405770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405770/commits/8fc7c1593dd5641aea14051ff52879fbd2636368
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required because the server fails to start when it cannot find
a route to send out mDNS packets.
---
 nixos/modules/services/audio/music-assistant.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index aaabe5c3ac4c..d48bb7f99f84 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -69,6 +69,9 @@ in
       description = "Music Assistant";
       documentation = [ "https://music-assistant.io" ];
 
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
       wantedBy = [ "multi-user.target" ];
 
       environment = {
