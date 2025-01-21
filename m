From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Include all NixOS systemd tests in the package's test output
Date: Tue, 21 Jan 2025 10:02:20 +0000
Message-ID: <375480.patch.8c94abc70ba0@nixpkgs.nixlore.dev>
In-Reply-To: <375480@nixpkgs.nixlore.dev>
References: <375480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375480/commits/8c94abc70ba0a81c555d849ef061c0638512e704
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it much easier to run tests for systemd updates.

The only test from `nixosTests.systemd-*` that's omitted is
`nixosTests.systemd-initrd-bridge` as it fails to evaluate.

As of this revision, the following tests fail:

- `nixosTests.systemd-initrd-vconsole`. Fails because it is looking
  for the machine to spit back `arstneio` but instead it responds with
  `rstneio` (no `a`). Hangs until it times out.
- `nixosTests.systemd-journal-gateway`. Fails because
  `Option --trust= is not available.` in `systemd-journal-gatewayd`.
- `nixosTests.systemd-journal`. Fails because the test auditd enabled
   errors: grep 'unit=systemd-journald' /var/log/audit/audit.log failed
- `nixosTests.installer-systemd-stage-1.clevisZfsParentDatasetFallback`.
   Hangs waiting for a password prompt.
- `nixosTests.installer-systemd-stage-1.bcachefsSimple` and
  `nixosTests.installer-systemd-stage-1.bcachefsEncrypted`. Fails to boot.
   I suspect this is a real issue, but I haven't dug in further.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/os-specific/linux/systemd/default.nix | 116 ++++++++++++++++++---
 1 file changed, 102 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4036c52d6eca..ab6fafa2f3f7 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -892,20 +892,108 @@ stdenv.mkDerivation (finalAttrs: {
       kbd
       ;
 
-    tests = {
-      inherit (nixosTests)
-        switchTest
-        systemd-journal
-        systemd-journal-gateway
-        systemd-journal-upload
-        ;
-      cross =
-        let
-          systemString = if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform";
-        in
-        pkgsCross.${systemString}.systemd;
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
+    tests =
+      let
+        # Some entries in the `nixosTests.systemd-*` set of attributes are collections of tests,
+        # not individual tests themselves. Let's gather them into one set.
+        gatherNixosTestsFromCollection =
+          prefix: collection:
+          lib.mapAttrs' (name: value: {
+            name = "${prefix}-${name}";
+            inherit value;
+          }) collection;
+
+        # Here's all the nixosTests that are collections of tests, rather than individual tests.
+        collectedNixosTests = lib.mergeAttrsList (
+          lib.mapAttrsToList gatherNixosTestsFromCollection {
+            inherit (nixosTests)
+              systemd-binfmt
+              systemd-boot
+              systemd-initrd-networkd
+              systemd-repart
+              installer-systemd-stage-1
+              ;
+          }
+        );
+
+        # ... and here's all the individual tests.
+        individualNixosTests = {
+          inherit (nixosTests)
+            fsck-systemd-stage-1
+            hibernate-systemd-stage-1
+            switchTest
+            systemd
+            systemd-analyze
+            systemd-bpf
+            systemd-confinement
+            systemd-coredump
+            systemd-cryptenroll
+            systemd-credentials-tpm2
+            systemd-escaping
+            systemd-initrd-btrfs-raid
+            systemd-initrd-luks-fido2
+            systemd-initrd-luks-keyfile
+            systemd-initrd-luks-empty-passphrase
+            systemd-initrd-luks-password
+            systemd-initrd-luks-tpm2
+            systemd-initrd-luks-unl0kr
+            systemd-initrd-modprobe
+            systemd-initrd-shutdown
+            systemd-initrd-simple
+            systemd-initrd-swraid
+            systemd-initrd-vconsole
+            systemd-initrd-networkd-ssh
+            systemd-initrd-networkd-openvpn
+            systemd-initrd-vlan
+            systemd-journal
+            systemd-journal-gateway
+            systemd-journal-upload
+            systemd-lock-handler
+            systemd-machinectl
+            systemd-networkd
+            systemd-networkd-bridge
+            systemd-networkd-dhcpserver
+            systemd-networkd-dhcpserver-static-leases
+            systemd-networkd-ipv6-prefix-delegation
+            systemd-networkd-vrf
+            systemd-no-tainted
+            systemd-nspawn
+            systemd-nspawn-configfile
+            systemd-oomd
+            systemd-portabled
+            systemd-resolved
+            systemd-shutdown
+            systemd-sysupdate
+            systemd-sysusers-mutable
+            systemd-sysusers-immutable
+            systemd-sysusers-password-option-override-ordering
+            systemd-timesyncd
+            systemd-timesyncd-nscd-dnssec
+            systemd-user-linger
+            systemd-user-tmpfiles-rules
+            systemd-misc
+            systemd-userdbd
+            systemd-homed
+            ;
+        };
+
+        # Finally, make an attrset we're fairly sure is just tests.
+        relevantNixosTests = lib.mapAttrs (
+          name: value:
+          assert lib.assertMsg (lib.isDerivation value) "${name} is not a derivation";
+          value
+        ) (individualNixosTests // collectedNixosTests);
+      in
+      relevantNixosTests
+      // {
+        cross =
+          let
+            systemString = if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform";
+          in
+          pkgsCross.${systemString}.systemd;
+
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      };
   };
 
   meta = {
