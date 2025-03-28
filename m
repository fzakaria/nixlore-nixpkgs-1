From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Fri, 28 Mar 2025 22:54:35 +0000
Message-ID: <393108.c2762777952@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2762777952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not encounter any of the file-not-found errors.

I still get
```
ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
```
when I run `nix-build -A immich.npmDeps`.
This might be related to `fetchNpmDeps` using `stdenvNoCC`.
Can you try replacing `postPatch` with `preBuild` or `preConfigure`?
