From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/ipa: Enable sudo and authorized_keys integration
Date: Mon, 06 May 2024 18:14:18 +0000
Message-ID: <309612.patch.3f1dd1189020@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/3f1dd11890200f39efd0481960179f47f56babfa
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ipa.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 543b1abfa672..0db0770f2b54 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -257,9 +257,12 @@ in {
       allowed_uids = ${concatStringsSep ", " cfg.ifpAllowedUids}
     '';
 
+    services.ntp.enable = true;
     services.ntp.servers = singleton cfg.server;
+
     services.sssd.enable = true;
-    services.ntp.enable = true;
+    services.sssd.sshAuthorizedKeysIntegration = true;
+    services.sssd.sudoIntegration = true;
 
     security.pki.certificateFiles = singleton cfg.certificate;
   };
