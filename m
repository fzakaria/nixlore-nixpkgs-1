From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs: set root mode to 0755
Date: Sun, 08 Dec 2024 15:12:21 +0000
Message-ID: <363247.c2526175662@nixpkgs.nixlore.dev>
In-Reply-To: <363247@nixpkgs.nixlore.dev>
References: <363247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363247#issuecomment-2526175662
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a simple builder of this
```nix
let                                                                                                                  
  pkgs = import <nixpkgs> { };                                                                                       
in                                                                                                                   
pkgs.callPackage ./nixos/lib/make-squashfs.nix {                                                                     
  fileName = "test";                                                                                                 
                                                                                                                     
  noStrip = true; # keep directory structure                                                                         
  comp = "zstd -Xcompression-level 6";                                                                               
                                                                                                                     
  storeContents = [ pkgs.hello ];                                                                                    
                                                                                                                     
  pseudoFiles = [                                                                                                    
    "/sbin d 0755 0 0"                                                                                               
    "/dev d 0755 0 0"                                                                                                
    "/proc d 0555 0 0"                                                                                               
    "/sys d 0555 0 0"                                                                                                
  ];                                                                                                                 
}
```
I had before:
```
bsh─❯ unsquashfs -ll result | head
drwxrwxrwx root/root               113 1979-12-31 19:00 squashfs-root
```
and after:
```
bsh─❯ unsquashfs -ll result | head -n 1
drwxr-xr-x root/root               113 1979-12-31 19:00 squashfs-root
```
