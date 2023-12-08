From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] apple-source-releases: Provide 10.13 darwin-stubs
Date: Fri, 08 Dec 2023 22:33:32 +0000
Message-ID: <273017.patch.1492a871d0ce@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/1492a871d0cefa1830c795f55f9b6c4f32e1557f
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/darwin/apple-source-releases/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..d96f15262d96 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -331,8 +331,13 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     # To enable splitting up the SDK bump into reviewable chunks before
     # switching to it wholesale.
     "10.13.6" = let applePackageMapping = namePath: applePackage''
-                      self."10.13.6" # Have packages depend on each other
-                                     # rather than previous versions.
+                      ( let callDarwin = pathInDarwin:
+                              self.newScope {} (./. + "/../${pathInDarwin}");
+                        in { darwin-stubs =
+                               callDarwin "darwin-stubs/10.13.6.nix" {};
+                        } // self."10.13.6" # Have packages depend on each other
+                                            # rather than previous versions.
+                      )
                       { }."${namePath}" or namePath;
                  in import ./macos-10.13.6.nix
                       { applePackage' = applePackageMapping; };
