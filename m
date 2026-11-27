From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:06 +0000
Message-ID: <594068.patch.db9c349df015@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/db9c349df0159e7cf241e2168b77254de48229d2
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 2360e97af3e0..37fa0c25e3fe 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -26,7 +26,7 @@ mkDerivation (
   args
   // {
     inherit pname version src;
-    pos = builtins.unsafeGetAttrPos "pname" args;
+    pos = args.pos or builtins.unsafeGetAttrPos "pname" args;
     patches = (args.patches or [ ]) ++ (patches.${pname} or [ ]);
 
     buildInputs = args.buildInputs or [ ];
