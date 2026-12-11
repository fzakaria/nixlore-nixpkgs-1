From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] sccache: restrict distributed builds to supported platforms
Date: Fri, 11 Dec 2026 23:23:26 +0000
Message-ID: <601084.patch.bd36658d7873@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/bd36658d7873a62fcc7b91c9dcc163c0d0d91187
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 9d965628f1c0..62b70de359a8 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -84,5 +84,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       anish
     ];
     license = lib.licenses.asl20;
+  }
+  // lib.optionalAttrs distributed {
+    # sccache-dist only builds on these platforms
+    # https://github.com/mozilla/sccache/blob/v0.21.0/src/bin/sccache-dist/main.rs#L38-L53
+    platforms =
+      lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64)
+      ++ lib.platforms.freebsd;
   };
 })
