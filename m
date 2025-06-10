From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/restrict-suid-sgid: init
Date: Tue, 10 Jun 2025 13:38:09 +0000
Message-ID: <415579.patch.fa4475679daa@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579/commits/fa4475679daae09922957d70b60001dc06f5d367
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/restrict-suid-sgid.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/restrict-suid-sgid.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cc4f7641b827..77cb7c64cb4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1181,6 +1181,7 @@ in
   restartByActivationScript = runTest ./restart-by-activation-script.nix;
   restic-rest-server = runTest ./restic-rest-server.nix;
   restic = runTest ./restic.nix;
+  restrict-suid-sgid = runTest ./restrict-suid-sgid.nix;
   retroarch = runTest ./retroarch.nix;
   rke2 = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./rke2 { };
   rkvm = handleTest ./rkvm { };
diff --git a/nixos/tests/restrict-suid-sgid.nix b/nixos/tests/restrict-suid-sgid.nix
new file mode 100644
index 000000000000..64098fe4117b
--- /dev/null
+++ b/nixos/tests/restrict-suid-sgid.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+{
+  name = "restrict-suid-sgid";
+  meta.maintainers = with lib.maintainers; [ grimmauld ];
+
+  nodes.machine = {
+    security.restrict-suid-sgid.enable = true;
+  };
+  testScript = ''
+    import json
+    allowed = ["suid-sgid-wrappers.service", "systemd-tmpfiles-resetup.service", "systemd-tmpfiles-setup.service"];
+    machine.wait_for_unit("default.target")
+
+    output = machine.succeed("systemctl list-units -o json -t service --no-pager --all")
+    for unit in json.loads(output):
+      if unit["load"] != "loaded":
+        continue
+      with subtest(unit["unit"]):
+        security_json = machine.succeed(f"systemd-analyze security {unit["unit"]} --json=short --no-pager")
+        for property in json.loads(security_json):
+          if property["name"] == "RestrictSUIDSGID":
+            assert (not property["set"]) if unit["unit"] in allowed else property["set"]
+  '';
+}
