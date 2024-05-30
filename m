From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.misc: Remove nix tests
Date: Thu, 30 May 2024 15:42:45 +0000
Message-ID: <315927.patch.e60c483eb9de@nixpkgs.nixlore.dev>
In-Reply-To: <315927@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927/commits/e60c483eb9de378593218c23142cb19ddbc199f3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to `nixosTests.nix-misc`
---
 nixos/tests/misc.nix | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index e7842debba7a..33b3ca2c11c2 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -44,28 +44,6 @@ in {
 
   testScript =
     ''
-      import json
-
-
-      def get_path_info(path):
-          result = machine.succeed(f"nix --option experimental-features nix-command path-info --json {path}")
-          parsed = json.loads(result)
-          return parsed
-
-
-      with subtest("nix-db"):
-          info = get_path_info("${foo}")
-          print(info)
-
-          if (
-              info[0]["narHash"]
-              != "sha256-BdMdnb/0eWy3EddjE83rdgzWWpQjfWPAj3zDIFMD3Ck="
-          ):
-              raise Exception("narHash not set")
-
-          if info[0]["narSize"] != 128:
-              raise Exception("narSize not set")
-
       with subtest("nixos-version"):
           machine.succeed("[ `nixos-version | wc -w` = 2 ]")
 
@@ -149,9 +127,6 @@ in {
       with subtest("shell-vars"):
           machine.succeed('[ -n "$NIX_PATH" ]')
 
-      with subtest("nix-db"):
-          machine.succeed("nix-store -qR /run/current-system | grep nixos-")
-
       with subtest("Test sysctl"):
           machine.wait_for_unit("systemd-sysctl.service")
           assert "1" == machine.succeed("sysctl -ne vm.swappiness").strip()
