From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/open-webui: update options default values
Date: Tue, 04 Jun 2024 20:00:31 +0000
Message-ID: <317286.patch.309451127f37@nixpkgs.nixlore.dev>
In-Reply-To: <317286@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286/commits/309451127f372e35354665063411fbfe6739a965
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
