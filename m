From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] nixosTests.nixos-test-driver.interactive-redeploy: init
Date: Tue, 16 Jan 2024 14:24:50 +0000
Message-ID: <281331.patch.c418bc56fc90@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/c418bc56fc90744810977d4d22dc52a79bde5cb8
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 .../interactive-redeploy.nix                  | 115 ++++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/interactive-redeploy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fcc429f3478..95bebba18a28 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -88,6 +88,7 @@ in {
   # Testing the test driver
   nixos-test-driver = {
     extra-python-packages = handleTest ./nixos-test-driver/extra-python-packages.nix {};
+    interactive-redeploy = pkgs.callPackage ./nixos-test-driver/interactive-redeploy.nix {};
     lib-extend = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./nixos-test-driver/lib-extend.nix {};
     node-name = runTest ./nixos-test-driver/node-name.nix;
     busybox = runTest ./nixos-test-driver/busybox.nix;
diff --git a/nixos/tests/nixos-test-driver/interactive-redeploy.nix b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
new file mode 100644
index 000000000000..b160a84621ef
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
@@ -0,0 +1,115 @@
+{
+  expect,
+  runCommand,
+  testers,
+  writeScript,
+}:
+let
+  test0 = testers.runNixOSTest {
+    name = "test-nixos-test-driver-interactive-redeploy-0";
+    nodes.machine = { config, pkgs, ... }: {
+      environment.etc."custom-test-marker".text = "test-0";
+    };
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("[[ $(cat /etc/custom-test-marker | tee /dev/stderr) == test-0 ]]")
+    '';
+  };
+  test1 = testers.runNixOSTest {
+    name = "test-nixos-test-driver-interactive-redeploy-1";
+    nodes.machine = { config, pkgs, ... }: {
+      environment.etc."custom-test-marker".text = "test-1";
+    };
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("[[ $(cat /etc/custom-test-marker | tee /dev/stderr) == test-1 ]]")
+    '';
+  };
+in
+runCommand "test-nixos-test-driver-interactive-redeploy" {
+  requiredSystemFeatures = ["nixos-test" "kvm"];
+  nativeBuildInputs = [ expect ];
+  passthru = {
+    inherit test0 test1;
+  };
+  expectScript = writeScript "test-nixos-test-driver-interactive-redeploy.expect" ''
+    proc log_header {message} {
+      send_user "\n================================================\n"
+      send_user "  $message\n"
+      send_user "================================================\n"
+    }
+
+    log_header "STARTING INTERACTIVE TEST DRIVER"
+
+    spawn ./result/bin/nixos-test-driver
+    log_user 1
+    set timeout 60
+
+    set test_script_sent 0
+
+    expect {
+      ">>>" {
+        log_header "STARTING TEST SCRIPT (test0)"
+        send "test_script()\r"
+      }
+      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
+      default { puts "unexpected output"; exit 1 }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for prompt"; exit 1 }
+    }
+
+    expect {
+      "finished: run the VM test script" {
+      }
+      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
+    }
+
+    log_header "REDEPLOYING"
+
+    # Docs example: nix-build . -A nixosTests.login.driverInteractive
+    send "rebuild(\"rm result; mv test1 result\")\r"
+
+    expect {
+      "finished: updating machines" { }
+      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for rebuild()"; exit 1 }
+    }
+
+    log_header "STARTING TEST SCRIPT (test1)"
+
+    send "test_script()\r"
+
+    expect {
+      "== test-1" { }
+      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test output"; exit 1 }
+    }
+
+    expect {
+      "finished: run the VM test script" {
+      }
+      "Traceback" { puts "test-nixos-test-driver-interactive-redeploy unexpected errore"; exit 1 }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for test_script()"; exit 1 }
+    }
+
+    log_header "EXITING"
+
+    send "exit\r"
+
+    expect {
+      eof { }
+      default { exp_continue }
+      timeout { puts "test-nixos-test-driver-interactive-redeploy timed out while waiting for exit"; exit 1 }
+    }
+
+    log_header "PASSED"
+  '';
+}
+''
+  ln -s ${test0.driverInteractive} result
+  ln -s ${test1.driverInteractive} test1
+  expect $expectScript
+  touch $out
+''
