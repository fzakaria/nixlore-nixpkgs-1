From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd service: start after network-online.target, not just network.target
Date: Thu, 24 Apr 2025 19:23:49 +0000
Message-ID: <401533.patch.8cd596dbdf73@nixpkgs.nixlore.dev>
In-Reply-To: <401533@nixpkgs.nixlore.dev>
References: <401533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401533/commits/8cd596dbdf733d2ffd691114b7236ff0f45c381c
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSMTPd can listen on individual interfaces, precisely speaking: on their IP addresses. Hence, the interfaces must be fully up for their addresses to be known before starting OpenSMTPd to avoid such errors at boot:

smtpd[1306]: dispatcher: smtpd: bind: Cannot assign requested address
---
 nixos/modules/services/mail/opensmtpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index 2fc628a64aeb..7434d1e6bf20 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -137,7 +137,7 @@ in
       in
       {
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        after = [ "network-online.target" ];
         serviceConfig.ExecStart = "${cfg.package}/sbin/smtpd -d -f ${conf} ${args}";
         environment.OPENSMTPD_PROC_PATH = "${procEnv}/libexec/opensmtpd";
       };
