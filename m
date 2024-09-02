From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/croc: fix --pass argument and code passing
Date: Mon, 02 Sep 2024 01:58:47 +0000
Message-ID: <338918.patch.cb097d74cc50@nixpkgs.nixlore.dev>
In-Reply-To: <338918@nixpkgs.nixlore.dev>
References: <338918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338918/commits/cb097d74cc5090a0e3e47386c8189361ec507083
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/croc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index ea14c59446a1..2e910f525261 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -3,7 +3,7 @@ let
   client = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.croc ];
   };
-  pass = pkgs.writeText "pass" "PassRelay";
+  pass = "PassRelay";
 in {
   name = "croc";
   meta = with pkgs.lib.maintainers; {
@@ -38,12 +38,12 @@ in {
     sender.execute("echo Hello World > testfile01.txt")
     sender.execute("echo Hello Earth > testfile02.txt")
     sender.execute(
-        "croc --pass ${pass} --relay relay send --code topSecret testfile01.txt testfile02.txt >&2 &"
+        "env CROC_SECRET=topSecret croc --pass ${pass} --relay relay send testfile01.txt testfile02.txt >&2 &"
     )
 
     # receive the testfiles and check them
     receiver.succeed(
-        "croc --pass ${pass} --yes --relay relay topSecret"
+        "env CROC_SECRET=topSecret croc --pass ${pass} --yes --relay relay"
     )
     assert "Hello World" in receiver.succeed("cat testfile01.txt")
     assert "Hello Earth" in receiver.succeed("cat testfile02.txt")
