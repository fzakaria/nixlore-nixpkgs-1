From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debootstrap: unable to bootstrap, missing libmount and libselinux
Date: Thu, 06 Feb 2025 17:20:35 +0000
Message-ID: <376458.c2640522164@nixpkgs.nixlore.dev>
In-Reply-To: <376458@nixpkgs.nixlore.dev>
References: <376458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376458#issuecomment-2640522164
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/tools/misc/debootstrap/default.nix b/pkgs/tools/misc/debootstrap/default.nix
index 96e003fe7204..b231ed05ab4c 100644
--- a/pkgs/tools/misc/debootstrap/default.nix
+++ b/pkgs/tools/misc/debootstrap/default.nix
@@ -35,6 +35,7 @@ let binPath = lib.makeBinPath [
     gnutar
     gzip
     perl
+    util-linux                                                                                                                                                                                                                                
     wget
     xz
   ];
```

This gets past mount being missing; I'm futzing with https://github.com/debuerreotype/debuerreotype right now, not debootstrap directly, but I expect that'd fix it too -- if you look at `strace -ff`, debootstrap doesn't try to use the chroot binary at that point, only the host ones in binPath.
