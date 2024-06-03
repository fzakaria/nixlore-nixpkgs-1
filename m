From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: add tests for install-grub-ng
Date: Mon, 03 Jun 2024 21:05:47 +0000
Message-ID: <317026.patch.d6bd08b06730@nixpkgs.nixlore.dev>
In-Reply-To: <317026@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026/commits/d6bd08b0673024cbe4be7339cdeeedf674cae23f
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 1 +
 nixos/tests/grub.nix      | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 478a9964f46a..c1f341ee1c47 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -410,6 +410,7 @@ in {
   grocy = handleTest ./grocy.nix {};
   grow-partition = runTest ./grow-partition.nix;
   grub = handleTest ./grub.nix {};
+  grub-ng = handleTest ./grub.nix { ng = true; };
   guacamole-server = handleTest ./guacamole-server.nix {};
   guix = handleTest ./guix {};
   gvisor = handleTest ./gvisor.nix {};
diff --git a/nixos/tests/grub.nix b/nixos/tests/grub.nix
index e0875e70f6a5..cffaa1bc049b 100644
--- a/nixos/tests/grub.nix
+++ b/nixos/tests/grub.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ lib, ... }: {
+import ./make-test-python.nix ({ lib, ng ? false, ... }: {
   name = "grub";
 
   meta = with lib.maintainers; {
@@ -13,6 +13,8 @@ import ./make-test-python.nix ({ lib, ... }: {
       enable = true;
       users.alice.password = "supersecret";
 
+      useInstallNg = ng;
+
       # OCR is not accurate enough
       extraConfig = "serial; terminal_output serial";
     };
