From: "Yi-Jyun Pan" <pan93412@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] php-packages: remove the merged soap patch
Date: Fri, 22 Nov 2024 12:07:14 +0000
Message-ID: <358128.patch.d6d48f0c6b05@nixpkgs.nixlore.dev>
In-Reply-To: <358128@nixpkgs.nixlore.dev>
References: <358128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358128/commits/d6d48f0c6b05d878be7aa793a44356c754bc2957
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 080b8f1f576d278a58319cfa35a41813fbe4c244)
---
 pkgs/top-level/php-packages.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index c02e9f8ed068..95772c0afc1c 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -682,13 +682,6 @@ in {
               url = "https://github.com/php/php-src/commit/4fe821311cafb18ca8bdf20b9d796c48a13ba552.patch";
               hash = "sha256-YC3I0BQi3o3+VmRu/UqpqPpaSC+ekPqzbORTHftbPvY=";
             })
-          ]
-          ++ lib.optionals (lib.versionAtLeast php.version "8.3") [
-            # https://github.com/php/php-src/pull/16733 (fix soap test)
-            (fetchpatch {
-              url = "https://github.com/php/php-src/commit/5c308d61db104854e4ff84ab123e3ea56e1b4046.patch";
-              hash = "sha256-xQ4Sg4kL0cgHYauRW2AzGgFXfcqtxeRVhI9zNh7CsoM=";
-            })
           ];
         }
         {
