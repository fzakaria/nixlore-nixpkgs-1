From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/munge: explicitly run in foreground
Date: Thu, 16 Nov 2023 18:28:23 +0000
Message-ID: <267936.patch.0445927f25dd@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/0445927f25dd882576ba7f766801899374c90122
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/munge.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
index 8c35a95996f9..66cca6253d8b 100644
--- a/nixos/modules/services/security/munge.nix
+++ b/nixos/modules/services/security/munge.nix
@@ -57,8 +57,7 @@ in
 
       serviceConfig = {
         ExecStartPre = "+${pkgs.coreutils}/bin/chmod 0400 ${cfg.password}";
-        ExecStart = "${pkgs.munge}/bin/munged --syslog --key-file ${cfg.password}";
-        PIDFile = "/run/munge/munged.pid";
+        ExecStart = "${pkgs.munge}/bin/munged --foreground --key-file ${cfg.password}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         User = "munge";
         Group = "munge";
