From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: support hass provider
Date: Fri, 06 Sep 2024 23:42:40 +0000
Message-ID: <340221.patch.55d27ddb65bc@nixpkgs.nixlore.dev>
In-Reply-To: <340221@nixpkgs.nixlore.dev>
References: <340221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340221/commits/55d27ddb65bcf625a2ca31e255db050b670ef60b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/providers.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 3fa13fe8b57c..0495e794b714 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -27,8 +27,9 @@
     fully_kiosk = ps: with ps; [
       python-fullykiosk
     ];
-    hass = [
-    ]; # missing hass-client
+    hass = ps: with ps; [
+      hass-client
+    ];
     hass_players = [
     ];
     jellyfin = ps: with ps; [
