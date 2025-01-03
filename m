From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: update musl patches
Date: Fri, 03 Jan 2025 11:34:47 +0000
Message-ID: <370566.patch.0352bab0f426@nixpkgs.nixlore.dev>
In-Reply-To: <370566@nixpkgs.nixlore.dev>
References: <370566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370566/commits/0352bab0f4262ed83cfa32bb5134e75fb20eefdd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous URL is no longer accessible, presumably because the
branch was rebased.  Happily, they're now in master.  I've added a
note to make sure we don't accidentally use unstable URLs again in
future.
---
 pkgs/os-specific/linux/systemd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 2858da955ff6..ed319199459e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -240,9 +240,12 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isMusl (
       let
+        # NOTE: the master-next branch does not have stable URLs.
+        # If we need patches that aren't in master yet, they'll have to be
+        # vendored.
         oe-core = fetchzip {
-          url = "https://git.openembedded.org/openembedded-core/snapshot/openembedded-core-86ab9abd1073474f25d0ad878d5bea01ba633772.tar.gz";
-          hash = "sha256-avTJC905erZIQ3OGBNwOcCgk0fQWju6X2P1kRJGxRYI=";
+          url = "https://git.openembedded.org/openembedded-core/snapshot/openembedded-core-4891f47cdaf919033bf1c02cc12e4805e5db99a0.tar.gz";
+          hash = "sha256-YKL/oC+rPZ2EEVNidEV+pJihZgUv7vLb0OASplgktn4=";
         };
       in
       map (patch: "${oe-core}/meta/recipes-core/systemd/systemd/${patch}") [
