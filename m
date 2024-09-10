From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Return cross pkgs only on x86_64-linux or aarch64-linux for testing
Date: Tue, 10 Sep 2024 17:51:09 +0000
Message-ID: <341067.patch.4415c7ea9bb2@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067/commits/4415c7ea9bb2bd95654f9c620bc40a8a1a6bed60
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because of https://gist.github.com/GrahamcOfBorg/aa78dac437d7e9d77fb47cd8142615c7
---
 pkgs/top-level/impure.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 463de791a1a6..7f0099b254f0 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -86,5 +86,6 @@ assert args ? system -> !(args ? localSystem);
 
 import ./. (builtins.removeAttrs args [ "system" ] // {
   inherit config overlays localSystem;
+} // (if ((localSystem.system or localSystem) == "x86_64-linux" || (localSystem.system or localSystem) == "aarch64-linux") then {
   crossSystem = { config = "aarch64-unknown-linux-gnu"; };
-})
+  } else {}) )
