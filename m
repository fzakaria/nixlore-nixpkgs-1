From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/opendkim: refine assertion for `cfg.configFile`
Date: Wed, 12 Feb 2025 11:18:10 +0000
Message-ID: <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/a36cde347ce95db9ed6e91f56a61ff92348f6e24
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index d95a3a05bc84..ef44da96406d 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -169,8 +169,8 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = !(cfg.domainConfigs != { } && cfg.configFile != null);
-        message = "services.opendkim: Cannot use both 'domainConfigs' and 'configFile' options simultaneously. Please use either one or the other.";
+        assertion = !((cfg.domainConfigs != { } || cfg.settings != { }) && cfg.configFile != null);
+        message = "services.opendkim: Cannot use both ('domainConfigs' or 'settings') and 'configFile' options simultaneously. Please use either one or the other.";
       }
     ];
 
