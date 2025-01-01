From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnee: fix build
Date: Wed, 01 Jan 2025 00:09:56 +0000
Message-ID: <369812.patch.40cac3319a35@nixpkgs.nixlore.dev>
In-Reply-To: <369812@nixpkgs.nixlore.dev>
References: <369812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369812/commits/40cac3319a35ad3b2b99c5c11dabc12dc4e72b8a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnee/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 0ff40d245763..adccf198f2ac 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  fetchDebianPatch,
   autoreconfHook,
   pkg-config,
   gtk2,
@@ -31,6 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://savannah.gnu.org/bugs/download.php?file_id=49534";
       hash = "sha256-Ar5SyVIEp8/knDHm+4f0KWAH+A5gGhXGezEqL7xkQhI=";
     })
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "9.2";
+      patch = "fix-implicit-declarations.patch";
+      hash = "sha256-ct/ATuiC6b7rw9n2wsRNKvfj02i7V20bMOzL7pKDd0A=";
+    })
   ];
 
   postPatch =
