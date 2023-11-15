From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: move default from 20.10 to 24
Date: Wed, 15 Nov 2023 21:32:13 +0000
Message-ID: <264461.c1813291023@nixpkgs.nixlore.dev>
In-Reply-To: <264461@nixpkgs.nixlore.dev>
References: <264461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264461#issuecomment-1813291023
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `aarch64-darwin`:

```
       error: Package ‘glibc-nolibgcc-2.38-23’ in /Users/ivan/projects/nixpkgs/pkgs/development/libraries/glibc/default.nix:183 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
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

I suppose #225309 is to blame here.

As per usual, CI did not highlight this as a failure:

* https://github.com/NixOS/nixpkgs/runs/18605170355
