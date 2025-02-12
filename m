From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/opendkim: fix RestrictAddressFamilies
Date: Wed, 12 Feb 2025 11:18:08 +0000
Message-ID: <381432.patch.3b9f3a84bf99@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/3b9f3a84bf992353309897e8a8e3b991e3af4322
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index 156ab9763a92..5e49dcd8f32c 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -278,7 +278,8 @@ in
         RemoveIPC = true;
         RestrictAddressFamilies = [
           "AF_INET"
-          "AF_INET6 AF_UNIX"
+          "AF_INET6"
+          "AF_UNIX"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
