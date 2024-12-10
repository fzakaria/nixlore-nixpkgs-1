From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/44] nixfmt
Date: Tue, 10 Dec 2024 14:18:43 +0000
Message-ID: <363935.patch.a0575dff3c5e@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/a0575dff3c5e3cac4706b755e57a9d7430614150
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 2f06a900550b..38ae98eb9c6b 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -386,7 +386,8 @@ let
       coreutils
       findutils
     ]
-    ++ lib.optional deterministic gptfdisk);
+    ++ lib.optional deterministic gptfdisk
+  );
 
   # I'm preserving the line below because I'm going to search for it across nixpkgs to consolidate
   # image building logic. The comment right below this now appears in 4 different places in nixpkgs :)
@@ -637,8 +638,10 @@ let
 
   buildSystem = pkgs.stdenv.buildPlatform.system;
   hostSystem = pkgs.stdenv.hostPlatform.system;
-  crossPkgs = if (hostSystem != buildSystem) then
-      import ../.. /*nixpkgs*/ { system = hostSystem; }
+  crossPkgs =
+    if (hostSystem != buildSystem) then
+      import ../.. # nixpkgs
+        { system = hostSystem; }
     else
       pkgs;
 
