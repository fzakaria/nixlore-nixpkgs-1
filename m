From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] [squashme] fix eval-nixpkgs-unstable-jobset
Date: Sat, 20 Jul 2024 04:35:53 +0000
Message-ID: <328582.patch.4ee5ad5929e6@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/4ee5ad5929e61334cd3bf246d475952b0580a1eb
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 1a8f82d7e589..3102c902c34f 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -253,7 +253,9 @@ let
           else if hasSuffix "-freebsd" config then
             let
               bootstrap = import ../stdenv/freebsd/make-bootstrap-tools.nix {
-                localSystem = { inherit config; };
+                pkgs = import ../.. {
+                  localSystem = { inherit config; };
+                };
               };
             in {
               inherit (bootstrap) build;  # test does't exist yet
