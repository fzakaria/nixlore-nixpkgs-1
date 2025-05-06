From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yeahconsole: mark broken on Darwin
Date: Tue, 06 May 2025 03:00:25 +0000
Message-ID: <404539.patch.3533cf2e4f25@nixpkgs.nixlore.dev>
In-Reply-To: <404539@nixpkgs.nixlore.dev>
References: <404539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404539/commits/3533cf2e4f25dc41a866a1807b25f46424f61050
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package fails to build on Darwin and I'm not sure why.
Change broken to reflect that. Caught in ZHF campaign.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ye/yeahconsole/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ye/yeahconsole/package.nix b/pkgs/by-name/ye/yeahconsole/package.nix
index a29f33096722..31fb1d9da27f 100644
--- a/pkgs/by-name/ye/yeahconsole/package.nix
+++ b/pkgs/by-name/ye/yeahconsole/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ jceb ];
     platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
