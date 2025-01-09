From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: relax checks after shellcheck filter
Date: Thu, 09 Jan 2025 02:29:53 +0000
Message-ID: <372270.patch.12cdd04306bc@nixpkgs.nixlore.dev>
In-Reply-To: <372270@nixpkgs.nixlore.dev>
References: <372270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372270/commits/12cdd04306bccb5c4bc9ea3e8848e99757c88118
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/flake.nix b/flake.nix
index 9873c1c94971..8510ce7e69bd 100644
--- a/flake.nix
+++ b/flake.nix
@@ -85,10 +85,6 @@
           self.legacyPackages.${system}.stdenv.hostPlatform.isLinux
           # Exclude power64 due to "libressl is not available on the requested hostPlatform" with hostPlatform being power64
           && !self.legacyPackages.${system}.targetPlatform.isPower64
-          # Exclude armv6l-linux due to "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
-          && system != "armv6l-linux"
-          # Exclude riscv64-linux due to "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
-          && system != "riscv64-linux"
         )
       {
         # Test that ensures that the nixosSystem function can accept a lib argument
