From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: recommend ignoring random_seed
Date: Fri, 30 May 2025 04:30:31 +0000
Message-ID: <412241.patch.70ac7f8bd8e0@nixpkgs.nixlore.dev>
In-Reply-To: <412241@nixpkgs.nixlore.dev>
References: <412241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412241/commits/70ac7f8bd8e0f5360bb396fff263d314a8009964
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/109033
---
 nixos/modules/programs/ccache.nix | 1 +
 pkgs/top-level/all-packages.nix   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index 99702f955162..7dad40fcec2c 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -81,6 +81,7 @@ in
           ccacheWrapper = super.ccacheWrapper.override {
             extraConfig = ''
               export CCACHE_COMPRESS=1
+              export CCACHE_SLOPPINESS=random_seed
               export CCACHE_DIR="${cfg.cacheDir}"
               export CCACHE_UMASK=007
               if [ ! -d "$CCACHE_DIR" ]; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31d490db37ae..4d8730850804 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7145,6 +7145,7 @@ with pkgs;
   #     ccacheWrapper = pkgs.ccacheWrapper.override {
   #       extraConfig = ''
   #         export CCACHE_COMPRESS=1
+  #         export CCACHE_SLOPPINESS=random_seed
   #         export CCACHE_DIR=/var/cache/ccache
   #         export CCACHE_UMASK=007
   #       '';
