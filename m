From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] darwin."10.13.6".hfs: Add version 407.30.1 from macOS 10.13.2
Date: Fri, 08 Dec 2023 22:33:33 +0000
Message-ID: <273017.patch.1e3623546ee2@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/1e3623546ee25e490ab12eaa2bd52229172d66e2
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From macOS version 10.13.3 to 10.15.3, Apple's sources for hfs do not
include the headers we need. So we are falling back to the most recent
available version predating macOS 10.13.6.
---
 .../os-specific/darwin/apple-source-releases/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..6a43bda77787 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -335,5 +335,12 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
                                      # rather than previous versions.
                       { }."${namePath}" or namePath;
                  in import ./macos-10.13.6.nix
-                      { applePackage' = applePackageMapping; };
+                      { applePackage' = applePackageMapping; }
+                 // { # hfs is missing the headers we need from the version
+                      # corresponding to macOS 10.13.3 to 10.15.3.
+                      hfs = applePackageMapping
+                        "hfs" "407.30.1" "macos-10.13.2"
+                        "sha256-YDVwkFWARimNcYdNfDlnDD3QZphO0zvuHwr41dj7SNU="
+                        {};
+                    };
 }
