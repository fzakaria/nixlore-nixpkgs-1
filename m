From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin."10.13.6".bsdmake: Include from developer-tools-3.1.3
Date: Fri, 08 Dec 2023 22:11:03 +0000
Message-ID: <272998.patch.6399e5c00695@nixpkgs.nixlore.dev>
In-Reply-To: <272998@nixpkgs.nixlore.dev>
References: <272998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272998/commits/6399e5c006954098ea26bf4a52b68554103ee296
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current source releases get this from version 3.2.6 of the Developer
Tools. However, this seems arbitrary since they were available as recent
as version 4.2 and as early as version 3.1.3.

My rationale for picking the oldest available source is if we introduced
it as early as that version we wouldn't have needed to ever bump it.
It's also a more honest representation of how old the sources we depend
on are.
---
 pkgs/os-specific/darwin/apple-source-releases/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index f9aae502e88b..355a9d5a609f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -334,5 +334,10 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
                                      # rather than previous versions.
                       { }."${namePath}" or namePath;
                  in import ./macos-10.13.6.nix
-                      { applePackage' = applePackageMapping; };
+                      { applePackage' = applePackageMapping; }
+                 // { bsdmake = applePackageMapping
+                        "bsdmake" "24" "developer-tools-313"
+                        "sha256-CW8zP5QZMhWTGp+rhrm8oHE/vSLsRlv1VRAGe1OUDmI="
+                        {};
+                    };
 }
