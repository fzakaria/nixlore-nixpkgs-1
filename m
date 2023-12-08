From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] darwin."10.13.6": Only include working source releases
Date: Fri, 08 Dec 2023 22:31:15 +0000
Message-ID: <273016.patch.3d578c1ba12a@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/3d578c1ba12afadd19d57fd4850faf64af44eab4
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the source releases build without changes to their expressions,
others require changes or the passing in of exceptional arguments. To
avoid evaluation of the entire "10.13.6" subset causing evaluation
errors we can include just the functional source releases.
---
 .../darwin/apple-source-releases/default.nix    | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 17cd2b58ef37..cfc7e16ecaa0 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -344,5 +344,20 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
             self."10.13.6"
             { }."${namePath}" or namePath;
       in
-      import ./macos-10.13.6.nix { applePackage' = applePackageMapping; };
+      {
+        inherit (import ./macos-10.13.6.nix { applePackage' = applePackageMapping; })
+          architecture
+          copyfile
+          Csu
+          dyld
+          libclosure
+          Libinfo
+          libmalloc
+          Libnotify
+          libresolv
+          mDNSResponder
+          objc4
+          removefile
+          ;
+      };
 }
