From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Tue, 30 Apr 2024 11:00:13 +0000
Message-ID: <307068.c2084996254@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2084996254
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this PR works with mandatory kernel modules when setting `boot.initrd.systemd.enable = true;`. :tada:

For merging this, either the scripted initrd needs to be fixed, or https://github.com/NixOS/nixpkgs/issues/287308 needs to be completed. Both options seem to be difficult. For fixing scripted initrd, this is a start:
```
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index ae05bc5ae88c..20630e686580 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -171,6 +171,9 @@ let
       # Copy ld manually since it isn't detected correctly
       cp -pv ${pkgs.stdenv.cc.libc.out}/lib/ld*.so.? $out/lib

+      # Copy libkmod because it is dlopened by systemd >=256
+      cp -pv ${pkgs.kmod.lib}/lib/libkmod.so.? $out/lib
+
       # Copy all of the needed libraries in a consistent order so
       # duplicates are resolved the same way.
       find $out/bin $out/lib -type f | sort | while read BIN; do
```

This includes libkmod.so.2 in the initrd, but still fails at runtime.
