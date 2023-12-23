From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Sat, 23 Dec 2023 01:27:20 +0000
Message-ID: <276038.c1868164008@nixpkgs.nixlore.dev>
In-Reply-To: <276038@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#issuecomment-1868164008
X-GitHub-Login: pete3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nick, 
Thanks very much for  this. Here are my results:
```
, withPython ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
```
This seems to have inverted the previous results. Now cross-compile builds run with pkgsCross succeed but native builds with pkgs throw the Python dependency error previously seen with the cross-builds.

## Builds 
### x86_64-linux NixOS 23.11 (no binfmt emulation)
- pkgsCross.aarch64-multiplatform.kismet [x]
- pkgs.kismet [] -- fails with Python dependency
- pkgs.kismet - withPython false [x]

### x86_64-linux Debian 11 (no qemu-user-static)
- pkgsCross.aarch64-multiplatform.kismet [x]
- pkgs.kismet [] -- fails with Python dependency
- pkgs.kismet - withPython false [x]

### aarch64-linux Ubuntu 22.04
- pkgs.kismet [] -- fails with Python dependency
- pkgs.kismet - withPython false [x]
