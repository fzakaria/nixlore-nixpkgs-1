From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd-ng: fix reproducibility problems
Date: Tue, 05 Dec 2023 09:53:08 +0000
Message-ID: <272125.r1764584608@nixpkgs.nixlore.dev>
In-Reply-To: <272125@nixpkgs.nixlore.dev>
References: <272125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272125#pullrequestreview-1764584608
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests using systemd as an initrd (`nix-build nixos/tests/systemd-initrd-*.nix`) still work fine.

This commit in fact makes the initrd reproducible. Tested as follows:

```ShellSession
# git diff
diff --git a/nixos/release.nix b/nixos/release.nix
index 2acc5ade7848..02121e072f75 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -151,7 +151,9 @@ in rec {


   # Build the initial ramdisk so Hydra can keep track of its size over time.
-  initialRamdisk = buildFromConfig ({ ... }: { }) (config: config.system.build.initialRamdisk);
+  initialRamdisk = buildFromConfig ({ ... }: {
+    boot.initrd.systemd.enable = true;
+  }) (config: config.system.build.initialRamdisk);

   kexec = forMatchingSystems supportedSystems (system: (import lib/eval-config.nix {
     inherit system;
# nix-build -A initialRamdisk.x86_64-linux ./nixos/release.nix
# nix-build -A initialRamdisk.x86_64-linux ./nixos/release.nix --check
```

Reviewed-by: veehaitch <veehaitch@users.noreply.github.com>
