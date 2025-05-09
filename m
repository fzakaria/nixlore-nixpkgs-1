From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Fri, 09 May 2025 13:23:03 +0000
Message-ID: <403985.c2866529392@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2866529392
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd Thanks for your highly skilled investigative efforts.

> At this point we have a couple of ways forward

> I also found that linux made that "unresolved symbol" error of resolve_btfid a warning in https://git.kernel.org/linus/5aad03685185b5133a28e1ee1d4e98d3fd3642a3

I tried to apply that patch to v5.10.237 , but it does not apply cleanly.  I haven't attepted to manually adjust it.  Maybe it's easy, but I probably would have to look very deeply into this to be sure of what I'm doing.

> Ah, in that case, yeah, I don't think anyone will mind if we turn this off.

I tried this patch

```diff
diff --git i/pkgs/os-specific/linux/kernel/common-config.nix w/pkgs/os-specific/linux/kernel/common-config.nix
index 0c5ee542de44..9aca1e63894a 100644
--- i/pkgs/os-specific/linux/kernel/common-config.nix
+++ w/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1102,7 +1102,7 @@ let
 
         # enable support for device trees and overlays
         OF = option yes;
-        OF_OVERLAY = option yes;
+        OF_OVERLAY = lib.mkIf ((lib.versionAtLeast version "5.11") || (lib.versionOlder version "5.10") || (!stdenv.hostPlatform.isx86_64)) (option yes);
 
         # Enable initrd support.
         BLK_DEV_INITRD = yes;
```

v5.10.237 compiles and boots/works on `x86_64-linux` (just a quick test inside qemu).  So this seems like an option worth persuing.

> so I'll reach out to upstream to sort this out

If this is a bug in `pahole` (I can't judge this, but you likely can), I guess fixing it there seems to be the best solution.  However, it might take a while for the fix to be developed and to reach nixpkgs.

Would you support the `OF_OVERLAY`-altering patch stated above?  Then I will gladly post it as pull request here, hoping we can fix linux 5.10 in time for the next stable release.
