From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add landlock, yama, and bpf defaults
Date: Fri, 16 May 2025 23:54:17 +0000
Message-ID: <407748.c2887859048@nixpkgs.nixlore.dev>
In-Reply-To: <407748@nixpkgs.nixlore.dev>
References: <407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407748#issuecomment-2887859048
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I don't yet know why LSM ordering is relevant or what happens when the ordering is wrong.

Observation:
Default kernel without additional parameters has `capability,landlock,yama,selinux,bpf`.
When I set `boot.kernelParams = [ "security=apparmor" ];` I get `capability,landlock,yama,apparmor,bpf`.
Notice how `apparmor` and `selinux` are before `bpf`, but after everything else.

---

I extended nixosTests.apparmor to verify your changes, but it seems broken.

```
vm-test-run-apparmor> subtest: LSMs loaded                                                                             
vm-test-run-apparmor> machine: must succeed: cat /sys/kernel/security/lsm; grep -q landlock /sys/kernel/security/lsm
vm-test-run-apparmor> machine: output: capability,apparmor
```

```diff
diff --git a/nixos/tests/apparmor/default.nix b/nixos/tests/apparmor/default.nix
index e2667df8ec80..76670cee938b 100644
--- a/nixos/tests/apparmor/default.nix
+++ b/nixos/tests/apparmor/default.nix
@@ -64,6 +64,12 @@ in
     ''
       machine.wait_for_unit("multi-user.target")
 
+      with subtest("LSMs loaded"):
+          machine.succeed("cat /sys/kernel/security/lsm; grep -q landlock /sys/kernel/security/lsm")
+          machine.succeed("cat /sys/kernel/security/lsm; grep -q yama /sys/kernel/security/lsm")
+          machine.succeed("cat /sys/kernel/security/lsm; grep -q bpf /sys/kernel/security/lsm")
+          machine.succeed("cat /sys/kernel/security/lsm; grep -q apparmor /sys/kernel/security/lsm")
+
       with subtest("AppArmor profiles are loaded"):
           machine.succeed("systemctl status apparmor.service")
```

When I set `security.apparmor.enable = false;` it expectedly fails, but with the new default values set `capability,landlock,yama,bpf`.
So I assume the list is still overwritten by the apparmor module.
