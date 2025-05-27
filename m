From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.containers-imperative: Fix eval
Date: Tue, 27 May 2025 14:24:03 +0000
Message-ID: <411421.patch.6041b78d8b45@nixpkgs.nixlore.dev>
In-Reply-To: <411421@nixpkgs.nixlore.dev>
References: <411421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411421/commits/6041b78d8b4572d184157465fe3d615f4a27cfea
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-imperative.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 746e72f54a32..630bcbdf64be 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -32,7 +32,7 @@
         let
           emptyContainer = import ../lib/eval-config.nix {
             modules = lib.singleton {
-              nixpkgs = { inherit (config.nixpkgs) localSystem; };
+              nixpkgs.hostPlatform = { inherit (pkgs.stdenv.hostPlatform) system; };
 
               containers.foo.config = { };
             };
