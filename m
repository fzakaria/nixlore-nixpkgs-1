From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `pkgs.stdenv` from `storeContents` to minify docker-container.nix.
Date: Fri, 19 Jan 2024 11:13:05 +0000
Message-ID: <279730.c1900213656@nixpkgs.nixlore.dev>
In-Reply-To: <279730@nixpkgs.nixlore.dev>
References: <279730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279730#issuecomment-1900213656
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some size comparisons. In here https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/profiles/docker-container.nix#L30 I removed the `pkgs.stdenv`.

With the removal:
```
-r--r--r-- 2 112M Jan  1  1970 nixos-system-x86_64-linux.tar.xz
```

Without the removal, as it is currently:
```
-r--r--r-- 2 172M Jan  1  1970 nixos-system-x86_64-linux.tar.xz
```

So the removal of `pkgs.stdenv` saves about 60M or 34%. I would say this is worth the change.

I built the tarball with:
```
nix-build ./nixpkgs/nixos -I nixos-config=./nixpkgs/nixos/modules/profiles/docker-container.nix -A config.system.build.tarball
```
I have not tested the functionality of the resulting tarball.
