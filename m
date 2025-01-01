From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/kmonad: make type of delay more strict
Date: Wed, 01 Jan 2025 17:53:38 +0000
Message-ID: <370010.patch.22ebf019dd84@nixpkgs.nixlore.dev>
In-Reply-To: <370010@nixpkgs.nixlore.dev>
References: <370010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370010/commits/22ebf019dd84d1e2fbf2b8ea5b495a2fcf205b2e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 657ff03cc341d2de5afa0b99c55c75e7f64b85e2)
---
 nixos/modules/services/hardware/kmonad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/kmonad.nix b/nixos/modules/services/hardware/kmonad.nix
index 8fa721a5f233..197a4752ed16 100644
--- a/nixos/modules/services/hardware/kmonad.nix
+++ b/nixos/modules/services/hardware/kmonad.nix
@@ -56,7 +56,7 @@ let
             };
 
             delay = lib.mkOption {
-              type = lib.types.int;
+              type = lib.types.ints.unsigned;
               default = 5;
               description = "The delay (in milliseconds) between compose key sequences.";
             };
