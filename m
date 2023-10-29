From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.xfce: Check if any coredumps are found
Date: Sun, 29 Oct 2023 23:25:08 +0000
Message-ID: <264260.patch.204ee865754f@nixpkgs.nixlore.dev>
In-Reply-To: <264260@nixpkgs.nixlore.dev>
References: <264260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264260/commits/204ee865754f5f3bb7316653f79c25ed63a78eed
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a regression test for https://gitlab.xfce.org/xfce/xfconf/-/issues/35.
---
 nixos/tests/xfce.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 2df1a5b6e8c3..9620e9188cbf 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -66,6 +66,9 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         machine.succeed("su - ${user.name} -c 'DISPLAY=:0 thunar >&2 &'")
         machine.wait_for_window("Thunar")
         machine.wait_for_text('(Pictures|Public|Templates|Videos)')
+
+      with subtest("Check if any coredumps are found"):
+        machine.succeed("(coredumpctl --json=short 2>&1 || true) | grep 'No coredumps found'")
         machine.sleep(10)
         machine.screenshot("screen")
     '';
