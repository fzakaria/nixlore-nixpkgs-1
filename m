From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.user-enable-option: fix build
Date: Fri, 07 Mar 2025 20:44:54 +0000
Message-ID: <388023.patch.5c5012444abd@nixpkgs.nixlore.dev>
In-Reply-To: <388023@nixpkgs.nixlore.dev>
References: <388023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388023/commits/5c5012444abd351528d7907cc38cd83b12197c24
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it failed in the linting phase as these f-strings were not needed.
---
 nixos/tests/user-enable-option.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/user-enable-option.nix b/nixos/tests/user-enable-option.nix
index 304777fd6a55..c8ba52b9690a 100644
--- a/nixos/tests/user-enable-option.nix
+++ b/nixos/tests/user-enable-option.nix
@@ -57,7 +57,7 @@ in
     machine.wait_for_unit("getty@tty1.service")
 
     with subtest("${normal-enabled} exists"):
-        check_fn = f"id ${normal-enabled}"
+        check_fn = "id ${normal-enabled}"
         machine.succeed(check_fn)
         machine.wait_until_tty_matches("1", "login: ")
         machine.send_chars("${normal-enabled}\n")
@@ -66,17 +66,17 @@ in
 
     with subtest("${normal-disabled} does not exist"):
         switch_to_tty(2)
-        check_fn = f"id ${normal-disabled}"
+        check_fn = "id ${normal-disabled}"
         machine.fail(check_fn)
 
     with subtest("${system-enabled} exists"):
         switch_to_tty(3)
-        check_fn = f"id ${system-enabled}"
+        check_fn = "id ${system-enabled}"
         machine.succeed(check_fn)
 
     with subtest("${system-disabled} does not exist"):
         switch_to_tty(4)
-        check_fn = f"id ${system-disabled}"
+        check_fn = "id ${system-disabled}"
         machine.fail(check_fn)
   '';
 }
