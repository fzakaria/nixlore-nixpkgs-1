From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.arrow: fix for current CRAN version 14.0.0.2
Date: Wed, 21 Feb 2024 19:49:03 +0000
Message-ID: <289274.c1957786418@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274#issuecomment-1957786418
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I did something wrong, but fetching your branch and trying to build an environment with arrow (with `nix-shell -I nixpkgs=/path/to/my/nixpkgs -p rPackages.arrow R`) resulted in :

```
source root is apache-arrow-15.0.0/cpp
setting SOURCE_DATE_EPOCH to timestamp 1705415968 of file apache-arrow-15.0.0/cpp/vcpkg.json
Running phase: patchPhase
applying patch /nix/store/jmaz1s435w12j487pxhxd5aarw5a44hx-arrow-cpp.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/package.nix b/package.nix
|index 23a2432..54a5ce3 100644
|--- a/package.nix
|+++ b/package.nix
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
error: builder for '/nix/store/q70ingv6zhxsz733cni9al8nj12d33is-arrow-cpp-15.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > --------------------------
       > |diff --git a/package.nix b/package.nix
       > |index 23a2432..54a5ce3 100644
       > |--- a/package.nix
       > |+++ b/package.nix
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/q70ingv6zhxsz733cni9al8nj12d33is-arrow-cpp-15.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/g2mnbz50i6b1xvici851x25qcpkvkm4z-r-arrow-14.0.0.2.drv' failed to build

```
