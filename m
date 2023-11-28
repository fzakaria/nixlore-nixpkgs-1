From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/slskd: allow omitting username from yaml config
Date: Tue, 28 Nov 2023 14:07:29 +0000
Message-ID: <270646.patch.fe086b47c67e@nixpkgs.nixlore.dev>
In-Reply-To: <270646@nixpkgs.nixlore.dev>
References: <270646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270646/commits/fe086b47c67e221503d6a948555011f1583bac01
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some users may prefer to specify this in the env file, as per
<https://github.com/slskd/slskd/blob/master/docs/config.md#username-and-password>
---
 nixos/modules/services/web-apps/slskd.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 33353a59440c..eb9d68f23fc0 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -41,7 +41,8 @@ in {
       type = path;
       description = ''
         Path to a file containing secrets.
-        It must at least contain the variable `SLSKD_SLSK_PASSWORD`
+        It must at least contain the variable `SLSKD_SLSK_PASSWORD`,
+        and if `services.slskd.settings.soulseek.username == null` then `SLSKD_SLSK_USERNAME` too.
       '';
     };
 
@@ -67,8 +68,9 @@ in {
 
           soulseek = {
             username = mkOption {
-              type = str;
+              type = types.nullOr str;
               description = "Username on the Soulseek Network";
+              default = null;
             };
             listen_port = mkOption {
               type = port;
