From: "John Mark Gabriel Caguicla" <jmg.caguicla@guarandoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tang: use templated RuntimeDirectory
Date: Sat, 10 May 2025 14:02:21 +0000
Message-ID: <405899.patch.fb402aa17274@nixpkgs.nixlore.dev>
In-Reply-To: <405899@nixpkgs.nixlore.dev>
References: <405899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405899/commits/fb402aa172746a7ce2084959d6cc544a06725d25
X-GitHub-Login: caguiclajmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tang.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
index 6bf03d107def..d54e4b02cebc 100644
--- a/nixos/modules/services/security/tang.nix
+++ b/nixos/modules/services/security/tang.nix
@@ -54,7 +54,7 @@ in
         StandardError = "journal";
         DynamicUser = true;
         StateDirectory = "tang";
-        RuntimeDirectory = "tang";
+        RuntimeDirectory = "tang-%i";
         StateDirectoryMode = "700";
         UMask = "0077";
         CapabilityBoundingSet = [ "" ];
