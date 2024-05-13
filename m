From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Mon, 13 May 2024 23:01:53 +0000
Message-ID: <303262.c2108945906@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2108945906
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur this happens for me also when I have anything mounted on top of /etc.

This reproduces it:

 ```patch
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index 087c06408a71..5b150c61b08f 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -25,6 +25,9 @@
       machine.succeed("/run/current-system/bin/switch-to-configuration test")
 
     with subtest("switching to a new generation"):
+      machine.succeed("mkdir /etc/mountpoint")
+      machine.succeed("mount -t tmpfs tmpfs /etc/mountpoint")
+
       machine.fail("stat /etc/newgen")
       machine.succeed("echo -n 'mutable' > /etc/mutable") 
```
