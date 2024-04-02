From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 02 Apr 2024 12:25:27 +0000
Message-ID: <287236.c2031907593@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2031907593
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably caused by NixOS tests being run offline?

Tested on https://github.com/NixOS/nixpkgs/commit/d8fe5e6c92d0d190646fb9f1056741a229980089:
```
% git diff                            
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 7342e8d04a39..7ef32db410f9 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -16,6 +16,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
     start_all()
     node.wait_for_unit("netbird-wt0.service")
     node.wait_for_file("/var/run/netbird/sock")
-    node.succeed("netbird status | grep -q 'Daemon status: NeedsLogin'")
+    output = node.succeed("netbird status")
+    assert False, output
   '';
 })
% nix-build . -A nixosTests.netbird
<................................................>
node # [    9.672276] netbird[801]: 2024-04-02T12:23:04Z INFO client/cmd/service_controller.go:64: started daemon server: /var/run/netbird/sock
(finished: waiting for unit netbird-wt0.service, in 10.77 seconds)
node: waiting for file '/var/run/netbird/sock'
(finished: waiting for file '/var/run/netbird/sock', in 0.03 seconds)
node: must succeed: netbird status
(finished: must succeed: netbird status, in 0.08 seconds)
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
    self.test_script()
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 5, in <module>
AssertionError: Daemon status: NeedsLogin

Run UP command to log in with SSO (interactive login):

 netbird up 

If you are running a self-hosted version and no SSO provider has been configured in your Management Server,
you can use a setup-key:

 netbird up --management-url <YOUR_MANAGEMENT_URL> --setup-key <YOUR_SETUP_KEY>

More info: https://docs.netbird.io/how-to/register-machines-using-setup-keys


kill vlan (pid 7)
```
