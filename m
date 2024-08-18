From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/open-webui: update options default values
Date: Sun, 18 Aug 2024 17:07:22 +0000
Message-ID: <335642.patch.35c839e9b565@nixpkgs.nixlore.dev>
In-Reply-To: <335642@nixpkgs.nixlore.dev>
References: <335642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335642/commits/35c839e9b565df2bb790ac5272df92504fbacc74
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 309451127f372e35354665063411fbfe6739a965)
---
 nixos/modules/services/misc/open-webui.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 636e4b7e66f4..a43e819aac80 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -24,7 +24,7 @@ in
 
       host = lib.mkOption {
         type = types.str;
-        default = "localhost";
+        default = "127.0.0.1";
         example = "0.0.0.0";
         description = ''
           The host address which the Open-WebUI server HTTP interface listens to.
@@ -42,7 +42,11 @@ in
 
       environment = lib.mkOption {
         type = types.attrsOf types.str;
-        default = { };
+        default = {
+          SCARF_NO_ANALYTICS = "True";
+          DO_NOT_TRACK = "True";
+          ANONYMIZED_TELEMETRY = "False";
+        };
         example = ''
           {
             OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
