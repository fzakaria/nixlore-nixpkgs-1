From: "John Soo" <johh.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vvenc: remove lib output on darwin - which has a cycle with out
Date: Wed, 25 Jun 2025 16:24:04 +0000
Message-ID: <419951.patch.a6d7e522faff@nixpkgs.nixlore.dev>
In-Reply-To: <419951@nixpkgs.nixlore.dev>
References: <419951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419951/commits/a6d7e522faff7434aed63f709e960b0c9c0b0ca7
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vv/vvenc/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
index 978c40798a8d..346bc65b8726 100644
--- a/pkgs/by-name/vv/vvenc/package.nix
+++ b/pkgs/by-name/vv/vvenc/package.nix
@@ -12,11 +12,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vvenc";
   version = "1.13.1";
 
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
+  outputs =
+    [
+      "out"
+      "dev"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # Workaround for cycle lib->out on darwin
+      "lib"
+    ];
 
   src = fetchFromGitHub {
     owner = "fraunhoferhhi";
