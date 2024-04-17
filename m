From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: set service working directory to `home`
Date: Wed, 17 Apr 2024 08:24:31 +0000
Message-ID: <304744.patch.78fcbd387911@nixpkgs.nixlore.dev>
In-Reply-To: <304744@nixpkgs.nixlore.dev>
References: <304744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304744/commits/78fcbd38791130665101d8f2ad34e48fe3898aa4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f53ced0368afd9eac3c9d63397f6619d5ac9a8e2)
---
 nixos/modules/services/misc/ollama.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 30c2b26d8322..17f5d92c1c86 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -80,7 +80,7 @@ in
       };
       serviceConfig = {
         ExecStart = "${lib.getExe ollamaPackage} serve";
-        WorkingDirectory = "%S/ollama";
+        WorkingDirectory = cfg.home;
         StateDirectory = [ "ollama" ];
         DynamicUser = true;
       };
