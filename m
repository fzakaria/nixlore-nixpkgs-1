From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 13 Feb 2025 02:57:21 +0000
Message-ID: <372931.c2655341375@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#issuecomment-2655341375
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I *believe* the issue isn't https://github.com/NixOS/nix/issues/11503 but rather just an ordinary case of a missing dependency in the installer test. `closureInfo` depends on `jq`, and while the `installation-device.nix` module adds `jq` to `system.extraDependencies`, it's not adding the right output. It needs to add `lib.getDev jq` instead. This appears to fix it:

```diff
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index a4e5a4aac790..f01867c7e29c 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -102,7 +102,7 @@ with lib;
         stdenv
         stdenvNoCC # for runCommand
         busybox
-        jq # for closureInfo
+        (lib.getDev jq) # for closureInfo
         # For boot.initrd.systemd
         makeInitrdNGTool
       ];
```

Alternatively, we could append `jq.all` to that `extraDependencies` list just to make sure we always have the whole thing.
