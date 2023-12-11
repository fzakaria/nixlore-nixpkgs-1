From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] fix nit pointed out by @SuperSandro2000
Date: Mon, 11 Dec 2023 15:09:51 +0000
Message-ID: <273567.patch.fc94afa32b5b@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/fc94afa32b5b7444cd385529abd8264fbb38ec6b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
index 208916f01489..e6c37175d435 100644
--- a/pkgs/tools/misc/shim/default.nix
+++ b/pkgs/tools/misc/shim/default.nix
@@ -26,7 +26,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [ elfutils ];
 
   env.NIX_CFLAGS_COMPILE = toString ([
-    "-I${toString elfutils.dev}/include"
+    "-I${elfutils.dev}/include"
     ]
   # Somehow the define doesn't end up in DEFINES for the scope of lib/,
   # so security_policy.c gets built without it, and that means it
