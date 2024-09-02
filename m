From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: add rustTarget for riscv32
Date: Mon, 02 Sep 2024 10:54:58 +0000
Message-ID: <338981.patch.bfe721e2f7f5@nixpkgs.nixlore.dev>
In-Reply-To: <338981@nixpkgs.nixlore.dev>
References: <338981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338981/commits/bfe721e2f7f5f3b62951d680a40fb6301b197047
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes buildPackages.rustc when cross compiling to riscv32.
---
 lib/systems/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index cee09791bf54..955bfa73e8bf 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -376,6 +376,7 @@ let
               "armv7l" = "armv7";
               "armv6l" = "arm";
               "armv5tel" = "armv5te";
+              "riscv32" = "riscv32gc";
               "riscv64" = "riscv64gc";
             }.${cpu.name} or cpu.name;
             vendor_ = final.rust.platform.vendor;
