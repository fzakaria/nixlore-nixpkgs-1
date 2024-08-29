From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matterbridge: 1.26.0 -> 1.26.0-unstable-2024-08-27
Date: Thu, 29 Aug 2024 17:21:25 +0000
Message-ID: <338232.patch.e3b0aa3cf132@nixpkgs.nixlore.dev>
In-Reply-To: <338232@nixpkgs.nixlore.dev>
References: <338232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338232/commits/e3b0aa3cf132d4f078a94ccd7d7d16a31bf57803
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/servers/matterbridge/default.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/matterbridge/default.nix b/pkgs/servers/matterbridge/default.nix
index 023bbe9ddc1e..d847c02f3aa2 100644
--- a/pkgs/servers/matterbridge/default.nix
+++ b/pkgs/servers/matterbridge/default.nix
@@ -1,25 +1,29 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
-buildGoModule rec {
+buildGoModule {
   pname = "matterbridge";
-  version = "1.26.0";
+  version = "1.26.0-unstable-2024-08-27";
 
   src = fetchFromGitHub {
     owner = "42wim";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-APlnJUu/ttK/S2AxO+SadU2ttmEnU+js/3GUf3x0aSQ=";
+    repo = "matterbridge";
+    rev = "c4157a4d5b49fce79c80a30730dc7c404bacd663";
+    hash = "sha256-ZnNVDlrkZd/I0NWmQMZzJ3RIruH0ARoVKJ4EyYVdMiw=";
   };
 
   subPackages = [ "." ];
 
   vendorHash = null;
 
-  meta = with lib; {
+  meta = {
     description = "Simple bridge between Mattermost, IRC, XMPP, Gitter, Slack, Discord, Telegram, Rocket.Chat, Hipchat(via xmpp), Matrix and Steam";
     homepage = "https://github.com/42wim/matterbridge";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ ryantm ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ ryantm ];
     mainProgram = "matterbridge";
   };
 }
