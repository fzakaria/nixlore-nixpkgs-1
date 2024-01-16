From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] nixfmt & correct typo
Date: Tue, 16 Jan 2024 14:24:52 +0000
Message-ID: <281331.patch.39ea584b6a82@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/39ea584b6a820f097958b0f2ec239d888999faa7
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interactive-redeploy.nix                  | 160 +++++++++---------
 1 file changed, 84 insertions(+), 76 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/interactive-redeploy.nix b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
index b160a84621ef..521621553f15 100644
--- a/nixos/tests/nixos-test-driver/interactive-redeploy.nix
+++ b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
@@ -7,9 +7,11 @@
 let
   test0 = testers.runNixOSTest {
     name = "test-nixos-test-driver-interactive-redeploy-0";
-    nodes.machine = { config, pkgs, ... }: {
-      environment.etc."custom-test-marker".text = "test-0";
-    };
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        environment.etc."custom-test-marker".text = "test-0";
+      };
     testScript = ''
       start_all()
       machine.wait_for_unit("multi-user.target")
@@ -18,9 +20,11 @@ let
   };
   test1 = testers.runNixOSTest {
     name = "test-nixos-test-driver-interactive-redeploy-1";
-    nodes.machine = { config, pkgs, ... }: {
-      environment.etc."custom-test-marker".text = "test-1";
-    };
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        environment.etc."custom-test-marker".text = "test-1";
+      };
     testScript = ''
       start_all()
       machine.wait_for_unit("multi-user.target")
@@ -28,88 +32,92 @@ let
     '';
   };
 in
-runCommand "test-nixos-test-driver-interactive-redeploy" {
-  requiredSystemFeatures = ["nixos-test" "kvm"];
-  nativeBuildInputs = [ expect ];
-  passthru = {
-    inherit test0 test1;
-  };
-  expectScript = writeScript "test-nixos-test-driver-interactive-redeploy.expect" ''
-    proc log_header {message} {
-      send_user "\n================================================\n"
-      send_user "  $message\n"
-      send_user "================================================\n"
-    }
+runCommand "test-nixos-test-driver-interactive-redeploy"
+  {
+    requiredSystemFeatures = [
+      "nixos-test"
+      "kvm"
+    ];
+    nativeBuildInputs = [ expect ];
+    passthru = {
+      inherit test0 test1;
+    };
+    expectScript = writeScript "test-nixos-test-driver-interactive-redeploy.expect" ''
+      proc log_header {message} {
+        send_user "\n================================================\n"
+        send_user "  $message\n"
+        send_user "================================================\n"
+      }
 
-    log_header "STARTING INTERACTIVE TEST DRIVER"
+      log_header "STARTING INTERACTIVE TEST DRIVER"
 
-    spawn ./result/bin/nixos-test-driver
-    log_user 1
-    set timeout 60
+      spawn ./result/bin/nixos-test-driver
+      log_user 1
+      set timeout 60
 
-    set test_script_sent 0
+      set test_script_sent 0
 
-    expect {
-      ">>>" {
-        log_header "STARTING TEST SCRIPT (test0)"
-        send "test_script()\r"
+      expect {
+        ">>>" {
+          log_header "STARTING TEST SCRIPT (test0)"
+          send "test_script()\r"
+        }
+        "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected error"; exit 1 }
+        default { puts "unexpected output"; exit 1 }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for prompt"; exit 1 }
       }
-      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
-      default { puts "unexpected output"; exit 1 }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for prompt"; exit 1 }
-    }
 
-    expect {
-      "finished: run the VM test script" {
+      expect {
+        "finished: run the VM test script" {
+        }
+        "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected error"; exit 1 }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
       }
-      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
-    }
 
-    log_header "REDEPLOYING"
+      log_header "REDEPLOYING"
 
-    # Docs example: nix-build . -A nixosTests.login.driverInteractive
-    send "rebuild(\"rm result; mv test1 result\")\r"
+      # Docs example: nix-build . -A nixosTests.login.driverInteractive
+      send "rebuild(\"rm result; mv test1 result\")\r"
 
-    expect {
-      "finished: updating machines" { }
-      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for rebuild()"; exit 1 }
-    }
+      expect {
+        "finished: updating machines" { }
+        "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected error"; exit 1 }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for rebuild()"; exit 1 }
+      }
 
-    log_header "STARTING TEST SCRIPT (test1)"
+      log_header "STARTING TEST SCRIPT (test1)"
 
-    send "test_script()\r"
+      send "test_script()\r"
 
-    expect {
-      "== test-1" { }
-      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test output"; exit 1 }
-    }
+      expect {
+        "== test-1" { }
+        "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected error"; exit 1 }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test output"; exit 1 }
+      }
 
-    expect {
-      "finished: run the VM test script" {
+      expect {
+        "finished: run the VM test script" {
+        }
+        "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected error"; exit 1 }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
       }
-      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
-    }
-
-    log_header "EXITING"
-
-    send "exit\r"
-
-    expect {
-      eof { }
-      default { exp_continue }
-      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for exit"; exit 1 }
-    }
-
-    log_header "PASSED"
-  '';
-}
-''
-  ln -s ${test0.driverInteractive} result
-  ln -s ${test1.driverInteractive} test1
-  expect $expectScript
-  touch $out
-''
+
+      log_header "EXITING"
+
+      send "exit\r"
+
+      expect {
+        eof { }
+        default { exp_continue }
+        timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for exit"; exit 1 }
+      }
+
+      log_header "PASSED"
+    '';
+  }
+  ''
+    ln -s ${test0.driverInteractive} result
+    ln -s ${test1.driverInteractive} test1
+    expect $expectScript
+    touch $out
+  ''
