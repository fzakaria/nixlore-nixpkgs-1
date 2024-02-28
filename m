From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pufferpanel: 2.6.9 -> 2.6.10
Date: Wed, 28 Feb 2024 09:08:09 +0000
Message-ID: <292039.patch.1166d279bd78@nixpkgs.nixlore.dev>
In-Reply-To: <292039@nixpkgs.nixlore.dev>
References: <292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292039/commits/1166d279bd78d639cff006f3025aa38bed15e3d7
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pufferpanel/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pufferpanel/package.nix b/pkgs/by-name/pu/pufferpanel/package.nix
index 268345a7c172..171746e9166a 100644
--- a/pkgs/by-name/pu/pufferpanel/package.nix
+++ b/pkgs/by-name/pu/pufferpanel/package.nix
@@ -12,13 +12,13 @@
 }:
 buildGoModule rec {
   pname = "pufferpanel";
-  version = "2.6.9";
+  version = "2.6.10";
 
   src = fetchFromGitHub {
     owner = "PufferPanel";
     repo = "PufferPanel";
     rev = "v${version}";
-    hash = "sha256-+ZZUoqCiSbrkaeYrm9X8SuX0INsGFegQNwa3WjBvgHQ=";
+    hash = "sha256-NGZ5jSlx8f6qgBamHxECq7x/7uKsWjAINzAPHTuoKp8=";
   };
 
   patches = [
@@ -49,6 +49,13 @@ buildGoModule rec {
     hash = "sha256-oWFXtV/dxzHv3sfIi01l1lHE5tcJgpVq87XgS6Iy62g=";
   };
 
+  # buildGoModule “helpfully” passes nativeBuildInputs (along with npm hook) to
+  # the goModules derivation. This breaks the build since the hook cannot find
+  # required dependencies.
+  overrideModAttrs = (_: {
+    inherit npmRoot npmDeps;
+  });
+
   vendorHash = "sha256-402ND99FpU+zNV1e5Th1+aZKok49cIEdpPPLLfNyL3E=";
   proxyVendor = true;
 
