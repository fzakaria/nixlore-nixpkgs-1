From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` build failure on x86_64-linux as of `921fb331`
Date: Thu, 25 Jan 2024 01:27:28 +0000
Message-ID: <281656.c1909195161@nixpkgs.nixlore.dev>
In-Reply-To: <281656@nixpkgs.nixlore.dev>
References: <281656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281656#issuecomment-1909195161
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ git bisect run nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaEnableForwardCompat = false; cudaCapabilities = [ "8.6" ]; }' -A magma
...
Bisecting: 0 revisions left to test after this (roughly 0 steps)
[7d161de78111dead45620ab77f7f97d99d044659] cudaPackages_12: 12.0 -> 12.2
running 'nix-build' '--arg' 'config' '{ allowUnfree = true; cudaSupport = true; cudaEnableForwardCompat = false; cudaCapabilities = [ "8.6" ]; }' '-A' 'magma'
/nix/store/ln1gii6bzffswcbw5jpy2bbzzqi8xw3g-magma-2.7.2
1620cc6e9ad6672ebaf2201cbde7a90152ebbef7 is the first bad commit
commit 1620cc6e9ad6672ebaf2201cbde7a90152ebbef7
Author: Someone Serge <sergei.kozlukov@aalto.fi>
Date:   Fri Nov 24 13:25:14 2023 +0000

    cudaPackages: 11.8 -> 12.2

 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)
bisect found first bad commit
```
