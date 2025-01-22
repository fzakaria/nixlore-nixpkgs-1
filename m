From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: Fix building against Boost 1.87.0
Date: Wed, 22 Jan 2025 11:52:45 +0000
Message-ID: <375803.patch.cff1638f8103@nixpkgs.nixlore.dev>
In-Reply-To: <375803@nixpkgs.nixlore.dev>
References: <375803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375803/commits/cff1638f810300414e1ff672cf5792a5dc28f927
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index a188326d9de4..e868cffd751e 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -7,6 +7,7 @@
   cubeb,
   curl,
   fetchFromGitHub,
+  fetchpatch,
   fmt_9,
   gamemode,
   glm,
@@ -65,6 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
     # > SPIRV-Tools-opt
     ./0000-spirv-tools-opt-cmakelists.patch
     ./0001-glslang-cmake-target.patch
+    (fetchpatch {
+      name = "fix-building-against-boost-187.patch";
+      url = "https://github.com/cemu-project/Cemu/commit/2b0cbf7f6b6c34c748585d255ee7756ff592a502.patch";
+      hash = "sha256-jHB/9MWZ/oNfUgZtxtgkSN/OnRARSuGVfXFFB9ldDpI=";
+    })
   ];
 
   nativeBuildInputs = [
