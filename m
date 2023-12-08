From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] darwin."10.13.6": Add configdHeaders
Date: Fri, 08 Dec 2023 22:33:30 +0000
Message-ID: <273017.patch.cd288372d5aa@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/cd288372d5aa29ec1d8b9abbd46093e2e3191bdf
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configdHeaders is a dependency of libresolv, which is a dependency of
configd so we need the headersOnly variant to break the circular
dependency.
---
 .../darwin/apple-source-releases/default.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..6652a6b64a6a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -335,5 +335,13 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
                                      # rather than previous versions.
                       { }."${namePath}" or namePath;
                  in import ./macos-10.13.6.nix
-                      { applePackage' = applePackageMapping; };
+                      { applePackage' = applePackageMapping; }
+                 // { configdHeaders = applePackageMapping
+                        "configd" "963.50.8" "macos-10.13.6"
+                        "18bfmylqpff3f2davs1g5a9ciawigysrx9pjvrzcrc4b751aqimn"
+                        { headersOnly = true;
+                          Security = null;
+                          xpc = null;
+                        };
+                    };
 }
