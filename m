From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: add darwin support
Date: Sun, 03 Mar 2024 10:36:47 +0000
Message-ID: <292984.c1975116732@nixpkgs.nixlore.dev>
In-Reply-To: <292984@nixpkgs.nixlore.dev>
References: <292984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292984#issuecomment-1975116732
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya , good point...

I had this issue when trying to test on darwin on nixpkgs 23.11:

```
error: Package ‘element-desktop-1.11.59’ in /Users/elian/Projects/nixpkgs/pkgs/applications/networking/instant-messengers/element/element-desktop.nix:147 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```

Seems that `element-desktop` is building just fine on `master`, but for some reason I didn't bother to check. 🤦🏻 
Thanks!
