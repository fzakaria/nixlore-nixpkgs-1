From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bicon: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:48:45 +0000
Message-ID: <601199.patch.6f2432c37b55@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199/commits/6f2432c37b55722672587ec24cabdc5371549e81
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicon/package.nix b/pkgs/by-name/bi/bicon/package.nix
index 62a0a8db3b6e..1f3aa11f1520 100644
--- a/pkgs/by-name/bi/bicon/package.nix
+++ b/pkgs/by-name/bi/bicon/package.nix
@@ -25,10 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     kbd
     xkbutils
-    perl
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoreconfHook
+    kbd # psfaddtable
+    perl # bicon-bdf2psf.pl
     pkg-config
   ];
 
