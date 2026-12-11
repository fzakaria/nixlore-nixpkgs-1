From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sccache: drop redundant dist-client feature
Date: Fri, 11 Dec 2026 23:23:25 +0000
Message-ID: <601084.patch.50e1e3d6fce4@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/50e1e3d6fce4b492e6a3bc5ccacacf0df5576233
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 0cc65de81494..9d965628f1c0 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -10,6 +10,7 @@
   cacert,
   versionCheckHook,
   nix-update-script,
+  # Also build the sccache-dist server; distributed client support is always built
   distributed ? false,
 }:
 
@@ -52,10 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
-  buildFeatures = lib.optionals distributed [
-    "dist-client"
-    "dist-server"
-  ];
+  buildFeatures = lib.optionals distributed [ "dist-server" ];
 
   nativeBuildInputs = [
     pkg-config
