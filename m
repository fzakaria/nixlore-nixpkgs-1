From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/userborn: add pwck and grpck
Date: Tue, 10 Sep 2024 15:30:08 +0000
Message-ID: <341039.patch.e31bb09912ed@nixpkgs.nixlore.dev>
In-Reply-To: <341039@nixpkgs.nixlore.dev>
References: <341039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341039/commits/e31bb09912ed813c97dacd483f67b120dad2c35b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/userborn.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/userborn.nix b/nixos/tests/userborn.nix
index c89880a14a5c..2c4f44b93ca5 100644
--- a/nixos/tests/userborn.nix
+++ b/nixos/tests/userborn.nix
@@ -99,6 +99,10 @@ in
     with subtest("sysusers group is created"):
       print(machine.succeed("getent group sysusers"))
 
+    with subtest("Check files"):
+      print(machine.succeed("grpck -r"))
+      print(machine.succeed("pwck -r"))
+
 
     machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
 
@@ -123,5 +127,9 @@ in
 
     with subtest("new-group group is created after switching to new generation"):
       print(machine.succeed("getent group new-group"))
+
+    with subtest("Check files"):
+      print(machine.succeed("grpck -r"))
+      print(machine.succeed("pwck -r"))
   '';
 }
