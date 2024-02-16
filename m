From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: PAM authentication fixes
Date: Fri, 16 Feb 2024 19:07:22 +0000
Message-ID: <289363.patch.df8e5c538dec@nixpkgs.nixlore.dev>
In-Reply-To: <289363@nixpkgs.nixlore.dev>
References: <289363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289363/commits/df8e5c538decb1d6fa0f4fc24f1ce9bbbff43cff
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow `KbdInteractiveAuthentication` to work when
`PasswordAuthentication` is disabled.
---
 nixos/modules/services/networking/ssh/sshd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index aca8343b7d59..2e3bbf095650 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -623,9 +623,9 @@ in
     networking.firewall.allowedTCPPorts = optionals cfg.openFirewall cfg.ports;
 
     security.pam.services.sshd =
-      { startSession = true;
-        showMotd = true;
-        unixAuth = cfg.settings.PasswordAuthentication;
+      { startSession = mkDefault true;
+        showMotd = mkDefault true;
+        unixAuth = mkDefault (cfg.settings.PasswordAuthentication || cfg.settings.KbdInteractiveAuthentication);
       };
 
     # These values are merged with the ones defined externally, see:
