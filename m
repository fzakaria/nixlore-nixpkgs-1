From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nvimpager: skip failing test
Date: Wed, 09 Dec 2026 18:48:50 +0000
Message-ID: <599971.patch.87ffcb6ec1e2@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971/commits/87ffcb6ec1e2e158b5222275d1c1fad98194ca4a
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184850.9Ir869Vor4aQc8slqEGLIOU4Tdc2kBCOefuUcoJUDxs@z>

Following neovim update to 0.13.0

https://github.com/teamtype/teamtype/issues/572
---
 pkgs/by-name/nv/nvimpager/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index a1dae709ab02..d8b8f59ea391 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -54,10 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   # filter out one test that fails in the sandbox of nix or with neovim v0.10
   # or on macOS
+  # Also, since neovim 0.13.0: https://github.com/teamtype/teamtype/issues/572
   preCheck = ''
     checkFlagsArray+=('BUSTED=busted --output TAP --exclude-tags=${
       "nix,v10" + lib.optionalString stdenv.hostPlatform.isDarwin ",mac"
-    }')
+    } --filter-out=parent%sdetection%sdetects')
   '';
 
   postFixup = ''
