From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blender: use correct Python version
Date: Wed, 10 Jul 2024 07:03:22 +0000
Message-ID: <326044.patch.36b9ee718819@nixpkgs.nixlore.dev>
In-Reply-To: <326044@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044/commits/36b9ee7188197be35099bece775351e24298bf65
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit 46861969d7e56eb98451d8a270b160c7cbbb37ea.
Using nixpkgs’s default Python was previously necessary to workaround a
problem that no longer exists: materialx always using the top-level
python3 instead of that which matches its dependents.

Using the same Python version as the upstream Blender release is desired
to ensure compatibility not only Blender itself but with the addon
ecosystem.

Also move the selection of non-nixpkgs-default Python to all-packages
rather than the pkg’s function args as that is the current preference
(as documented in
./pkgs/by-name/README.md#changing-implicit-attribute-defaults).
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06f85d5b605a..a7413bf53321 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29582,6 +29582,7 @@ with pkgs;
 
   blender = callPackage  ../applications/misc/blender {
     openexr = openexr_3;
+    python3Packages = python311Packages;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
   };
 
