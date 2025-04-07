From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] centrifugo: add valodim as maintainer
Date: Mon, 07 Apr 2025 13:37:06 +0000
Message-ID: <396824.patch.119b243fd368@nixpkgs.nixlore.dev>
In-Reply-To: <396824@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824/commits/119b243fd36828e3a3693b679068a2cbc827b36f
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/centrifugo.nix             | 5 ++++-
 pkgs/by-name/ce/centrifugo/package.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/centrifugo.nix b/nixos/tests/centrifugo.nix
index 51afeb3dee76..5867297c3d30 100644
--- a/nixos/tests/centrifugo.nix
+++ b/nixos/tests/centrifugo.nix
@@ -10,7 +10,10 @@ in
 { lib, ... }:
 {
   name = "centrifugo";
-  meta.maintainers = [ lib.maintainers.tie ];
+  meta.maintainers = [
+    lib.maintainers.tie
+    lib.maintainers.valodim
+  ];
 
   nodes = lib.listToAttrs (
     lib.imap0 (index: name: {
diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
index 07ed329661d1..9a74648e6efa 100644
--- a/pkgs/by-name/ce/centrifugo/package.nix
+++ b/pkgs/by-name/ce/centrifugo/package.nix
@@ -56,7 +56,10 @@ buildGoModule rec {
     homepage = "https://centrifugal.dev";
     changelog = "https://github.com/centrifugal/centrifugo/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.tie ];
+    maintainers = [
+      lib.maintainers.tie
+      lib.maintainers.valodim
+    ];
     mainProgram = "centrifugo";
   };
 }
