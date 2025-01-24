From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmsynth
Date: Fri, 24 Jan 2025 18:19:38 +0000
Message-ID: <373829.c2613130552@nixpkgs.nixlore.dev>
In-Reply-To: <373829@nixpkgs.nixlore.dev>
References: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829#issuecomment-2613130552
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmsynth build script can’t find `ttl2c` executable which at least used to be provided by `lvtk` package:
```console
$ nix-locate bin/ttl2c
lvtk.out 382,920 x /nix/store/rwpnmksjis1ylgkgq0w08i33phcabi5i-lvtk-1.2.0/bin/ttl2c
```
See 90e82d4863cf585f5f250ba536dd9960392c3b15 there was an update from `1.2.0` to `1.2.0-unstable-2024-11-06`, it seems after this change the executable disappeared:
```console
$ nix-build -E 'with import <nixpkgs> {}; lvtk' -o result
/nix/store/8408q46babbbixws014zz94g9rjq0l5m-lvtk-1.2.0-unstable-2024-11-06
$ ls -lah result/
total 5.2M
dr-xr-xr-x    4 root root    32 Jan  1  1970 .
drwxrwxr-t 9399 root nixbld 20M Jan 24 19:48 ..
dr-xr-xr-x    3 root root    22 Jan  1  1970 include
dr-xr-xr-x    3 root root    81 Jan  1  1970 lib
```
