From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/all-tests: Set hydraPlatforms
Date: Fri, 09 May 2025 14:19:58 +0000
Message-ID: <405599.patch.8c9fc4a76c2b@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599/commits/8c9fc4a76c2b4300cf83fde1c50407865ae5a2de
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only sets hydraPlatforms for the in-tree tests.
See the preceding revert commit which reverts the previous solution.

Co-Authored-By: Vladimír Čunát <v@cunat.cz>
---
 nixos/tests/all-tests.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 22058134ecb2..4d7fc2ab0d53 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -90,12 +90,22 @@ let
 
   inherit
     (rec {
+
+      metaModule = {
+        _file = "${__curPos.file}##metaModule";
+        meta = {
+          # Infra issue: virtualization on darwin doesn't seem to work yet.
+          hydraPlatforms = platforms.linux;
+        };
+      };
+
       doRunTest =
         arg:
         ((import ../lib/testing-python.nix { inherit system pkgs; }).evalTest {
           imports = [
             arg
             readOnlyPkgs
+            metaModule
           ];
         }).config.result;
       findTests =
