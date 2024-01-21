From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` build failure on x86_64-linux as of `921fb331`
Date: Sun, 21 Jan 2024 23:56:50 +0000
Message-ID: <281656.c1902810590@nixpkgs.nixlore.dev>
In-Reply-To: <281656@nixpkgs.nixlore.dev>
References: <281656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281656#issuecomment-1902810590
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell:~/src/nix-config]$ nm /nix/store/lyzm3nhj4z7v53ww9xglifmg37d5b4qs-openblas-0.3.25/lib/libopenblas.so | grep -i dnrm2
000000000012a800 T cblas_dnrm2
0000000000128c10 T dnrm2_
0000000000741a00 T dnrm2_k_BARCELONA
```
This shows that fortran name mangling is using the added underscore `_`.
(See https://github.com/CEED/MAGMA/blob/master/example/README.txt )

Magma should have the flag "-DADD_" set during compilation to fix this
