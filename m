From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernelPatches description update
Date: Mon, 24 Mar 2025 06:51:54 +0000
Message-ID: <392641.patch.c35a0d969020@nixpkgs.nixlore.dev>
In-Reply-To: <392641@nixpkgs.nixlore.dev>
References: <392641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392641/commits/c35a0d9690204152081c18952090d49fec1fdb80
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added possible options as well as their description in the "description" section
---
 nixos/modules/system/boot/kernel.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 7960b8e2fb37..fc678e4d758a 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -91,7 +91,13 @@ in
         ]
       '';
       description = ''
-        A list of additional patches to apply to the kernel. Every item should be an attribute set as shown in the example below.
+        A list of additional patches to apply to the kernel. Every item should be an attribute set as shown below.
+
+        * **`name`**: (Required) Descriptive name (e.g., `"foo"`).
+        * **`patch`**: (Required, or `null`) Path to patch source (e.g., `./foo.patch`).
+        * **`extraStructuredConfig`**: (Optional) Configuration options (e.g., `{ FOO = lib.kernel.yes; }`).
+        * **`features`**: (Optional) Kernel "features" (e.g., `{ foo = true; }`).
+        * **`extraConfig`**: (Optional, deprecated) String config options (e.g., `"FOO y"`).
 
         There's a small set of existing kernel patches in Nixpkgs, available as `pkgs.kernelPatches`,
         that follow this format and can be used directly.
