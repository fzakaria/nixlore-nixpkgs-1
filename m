From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.samba: add anthonyroussel to maintainers
Date: Mon, 08 Apr 2024 21:48:19 +0000
Message-ID: <302681.patch.516aef285773@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681/commits/516aef28577319dd1978e97107464e4725f51260
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/samba.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
index 89d51aed35d8..2501fea2d376 100644
--- a/nixos/tests/samba.nix
+++ b/nixos/tests/samba.nix
@@ -1,7 +1,7 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "samba";
 
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.anthonyroussel ];
 
   nodes = {
     client =
@@ -35,8 +35,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       };
   };
 
-  # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found
-
   testScript = ''
     server.start()
     server.wait_for_unit("samba.target")
