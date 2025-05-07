From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i4tools: init at 3.07.001
Date: Wed, 07 May 2025 01:37:08 +0000
Message-ID: <404785.c2856771989@nixpkgs.nixlore.dev>
In-Reply-To: <404785@nixpkgs.nixlore.dev>
References: <404785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404785#issuecomment-2856771989
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem of not being able to connect may be that i4Tools is using `.so` libraries from other packages installed on my system instead of from the bundled libraries of its own. Therefore, I tried this in the install phase:
```shell
makeWrapper $phome/run.sh $out/bin/i4Tools --prefix LD_LIBRARY_PATH : $phome/lib
```
(The [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=i4tools-bin#n45) did the same thing). However, now it fails due to this error:
```
/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash: /nix/store/h9fmh64n6nfz9ii7kpa75dfw8a8hg4x1-i4tools-3.07.001/opt/i4Tools/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash)
/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash: /nix/store/h9fmh64n6nfz9ii7kpa75dfw8a8hg4x1-i4tools-3.07.001/opt/i4Tools/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash)
```
Apparently `libc.so.6` bundled by i4Tools is not compatible with glibc 2.40 (I wonder why the AUR package does not have the same problem though). Therefore, I try to prefix `LD_LIBRARY_PATH` by the glibc package from nixpkgs so that i4Tools uses libc.so from nixpkgs. Then the app launches fine but still cannot connect to Apple devices.
