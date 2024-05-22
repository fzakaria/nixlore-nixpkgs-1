From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/nix: replace gcc.arch with cpu model
Date: Wed, 22 May 2024 01:45:12 +0000
Message-ID: <313539.patch.9711e51b1457@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/9711e51b145794bd6d559a433c011cecdd03743c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 9505c60d4f63..b99dff5c368e 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -379,10 +379,10 @@ in
       substituters = mkAfter [ "https://cache.nixos.org/" ];
       system-features = mkDefault (
         [ "nixos-test" "benchmark" "big-parallel" "kvm" ] ++
-        optionals (pkgs.stdenv.hostPlatform ? gcc.arch) (
-          # a builder can run code for `gcc.arch` and inferior architectures
-          [ "gccarch-${pkgs.stdenv.hostPlatform.gcc.arch}" ] ++
-          map (x: "gccarch-${x}") (systems.architectures.inferiors.${pkgs.stdenv.hostPlatform.gcc.arch} or [])
+        optionals (pkgs.stdenv.hostPlatform ? cpuModel && pkgs.stdenv.hostPlatform.cpuModel.gnu != "generic") (
+          # a builder can run code for `cpuModel.gnu`
+          [ "gccarch-${pkgs.stdenv.hostPlatform.cpuModel.gnu}" ] ++
+          map (x: "gccarch-${x}") (pkgs.stdenv.hostPlatform.cpuModel.inferiors or [])
         )
       );
     };
