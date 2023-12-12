From: "Vincent Ambo" <mail@tazj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-serve: fix module compatibility with unflaked Nix
Date: Tue, 12 Dec 2023 16:36:52 +0000
Message-ID: <273786.patch.c87a24ca5b79@nixpkgs.nixlore.dev>
In-Reply-To: <273786@nixpkgs.nixlore.dev>
References: <273786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273786/commits/c87a24ca5b7927440ac74efa92f0c73c770cf992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `extra-allowed-users` was introduced in Nix 2.4, and fails
config validation on Nix 2.3.

(cherry picked from commit b2f67d3f4847c61bf0b3fc4c41796c87df9f92b3)
---
 nixos/modules/services/networking/nix-serve.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 8c4352bc95e8..86bb603e1271 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -67,7 +67,9 @@ in
   };
 
   config = mkIf cfg.enable {
-    nix.settings.extra-allowed-users = [ "nix-serve" ];
+    nix.settings = lib.optionalAttrs (lib.versionAtLeast config.nix.package.version "2.4") {
+      extra-allowed-users = [ "nix-serve" ];
+    };
 
     systemd.services.nix-serve = {
       description = "nix-serve binary cache server";
