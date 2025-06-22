From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.ajantv2: mark broken for 5.{10,15}-hardened
Date: Sun, 22 Jun 2025 18:47:40 +0000
Message-ID: <419060.patch.7e3004638f34@nixpkgs.nixlore.dev>
In-Reply-To: <419060@nixpkgs.nixlore.dev>
References: <419060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419060/commits/7e3004638f34a2eabff6d1d4a1e25f0b54386480
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ajantv2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index ba298dc278ee..3706e4f0e211 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -35,5 +35,7 @@ stdenv.mkDerivation {
       "aarch64-linux"
     ];
     description = "AJA video driver";
+    # FTB for hardened 5.10/5.15 kernels
+    broken = kernel.kernelOlder "6" && kernel.isHardened;
   };
 }
