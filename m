From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sssd: fix KCM to use new krb5 settings
Date: Wed, 17 Jul 2024 14:29:40 +0000
Message-ID: <327930.patch.645052a47311@nixpkgs.nixlore.dev>
In-Reply-To: <327930@nixpkgs.nixlore.dev>
References: <327930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327930/commits/645052a47311e0e5b2a5daa608ca5237ec162055
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

krb5.libdefaults moved to security.krb5.settings.libdefaults in PR #243169.

(cherry picked from commit 375ef3c12778f0e04177c83c76cd803d2a1e4cc5)
---
 nixos/modules/services/misc/sssd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 4429b20174d9..f2798c1f30b4 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -145,7 +145,7 @@ in {
         # https://github.com/krb5/krb5/blob/krb5-1.19.3-final/src/include/kcm.h#L43
         listenStreams = [ "/var/run/.heim_org.h5l.kcm-socket" ];
       };
-      krb5.libdefaults.default_ccache_name = "KCM:";
+      security.krb5.settings.libdefaults.default_ccache_name = "KCM:";
     })
 
     (mkIf cfg.sshAuthorizedKeysIntegration {
