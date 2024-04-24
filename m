From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/evcc: restart on failure
Date: Wed, 24 Apr 2024 11:36:47 +0000
Message-ID: <306504.patch.a8a03314f7cb@nixpkgs.nixlore.dev>
In-Reply-To: <306504@nixpkgs.nixlore.dev>
References: <306504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306504/commits/a8a03314f7cb56c248989b3bbe8836e2054dc3bd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfa475854a7c4aa1b7b5e4d90990c81583186c99)
---
 nixos/modules/services/home-automation/evcc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/evcc.nix b/nixos/modules/services/home-automation/evcc.nix
index d0ce3fb4a1ce..b59a0ca93c5d 100644
--- a/nixos/modules/services/home-automation/evcc.nix
+++ b/nixos/modules/services/home-automation/evcc.nix
@@ -62,6 +62,7 @@ in
         DynamicUser = true;
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
+        Restart = "on-failure";
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
