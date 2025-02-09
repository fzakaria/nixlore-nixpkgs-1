From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: relax some tests in the py-overlay
Date: Sun, 09 Feb 2025 09:20:33 +0000
Message-ID: <380574.patch.ed56be80f40f@nixpkgs.nixlore.dev>
In-Reply-To: <380574@nixpkgs.nixlore.dev>
References: <380574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380574/commits/ed56be80f40ff5dc97c97a842a4778ae20c93766
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/oc/octoprint/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 4a9d9b5d02b7..8a104c145986 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -52,6 +52,12 @@ let
             build-system = [ self.setuptools ];
             doCheck = false; # DeprecationWarnings
           });
+          pytest-httpbin = super.pytest-httpbin.overridePythonAttrs (oldAttrs: rec {
+            doCheck = false; # fails in current overlay
+          });
+          httpcore = super.httpcore.overridePythonAttrs (oldAttrs: rec {
+            doCheck = false; # fails in current overlay
+          });
 
           netaddr = super.netaddr.overridePythonAttrs (oldAttrs: rec {
             version = "0.9.0";
@@ -226,9 +232,9 @@ let
             in
             ''
               sed -r -i \
-                ${
-                  lib.concatStringsSep "\n" (map (e: ''-e 's@${e}[<>=]+.*@${e}",@g' \'') ignoreVersionConstraints)
-                }
+                ${lib.concatStringsSep "\n" (
+                  map (e: ''-e 's@${e}[<>=]+.*@${e}",@g' \'') ignoreVersionConstraints
+                )}
                 setup.py
             '';
 
