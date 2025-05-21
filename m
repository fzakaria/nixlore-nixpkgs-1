From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Stop using `with lib` in meta
Date: Wed, 21 May 2025 15:26:15 +0000
Message-ID: <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/d69e4c1df4096c885c3f4d558b5c4e986ed508a8
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
index 872f86844f6f..dd95770514f4 100644
--- a/pkgs/by-name/wo/wordfence-cli/package.nix
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -76,14 +76,12 @@ let
           '';
     };
 
-    meta = with lib; {
+    meta = {
       description = "Wordfence malware and vulnerability scanner command line utility";
       homepage = "https://github.com/wordfence/wordfence-cli";
       changelog = "https://github.com/wordfence/wordfence-cli/releases";
-      license = licenses.gpl3;
-      maintainers = with maintainers; [
-        am-on
-      ];
+      license = lib.licenses.gpl3;
+      maintainers = [ lib.maintainers.am-on ];
       platforms = [
         "x86_64-linux"
       ];
