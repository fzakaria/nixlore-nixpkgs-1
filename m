From: "Kai Norman Clasen" <k.clasen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefly-iii: change statedirectory
Date: Fri, 14 Jun 2024 20:39:07 +0000
Message-ID: <319896.patch.14b558e0949b@nixpkgs.nixlore.dev>
In-Reply-To: <319896@nixpkgs.nixlore.dev>
References: <319896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319896/commits/14b558e0949b2429b3c5fbc4c8f476b4ec186a0c
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `StateDirectory=firefly-iii` instead of trying to derive it from
`dataDir` + add `dataDir` to `ReadWritePaths`, allowing `dataDir` to be
set to full paths outside of `/var/lib`.
---
 nixos/modules/services/web-apps/firefly-iii.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 6b383139c891..3e51bd226b02 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -46,7 +46,8 @@ let
     Type = "oneshot";
     User = user;
     Group = group;
-    StateDirectory = "${removePrefix "/var/lib/" cfg.dataDir}";
+    StateDirectory = "firefly-iii";
+    ReadWritePaths = [cfg.dataDir];
     WorkingDirectory = cfg.package;
     PrivateTmp = true;
     PrivateDevices = true;
