From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nawk: 20230911 -> 20240311
Date: Mon, 18 Mar 2024 10:06:18 +0000
Message-ID: <295425.r1942495580@nixpkgs.nixlore.dev>
In-Reply-To: <295425@nixpkgs.nixlore.dev>
References: <295425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295425#pullrequestreview-1942495580
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am getting a hash mismatch when building the update:

```console
$ nixpkgs-review pr 295425
[...]
error: hash mismatch in fixed-output derivation '/nix/store/a77n67mz1mpri37q1yl0h64r65ydncbk-source.drv':
         specified: sha256-4iAQR8djhhp5Yn4H1IdzotQLY0d/Gz/vNQPfAUNQV0A=
            got:    sha256-9SxeYsTFrsJ+Cg43QjQihi2Ij0qdJvTnyGGhUHJHjuU=
error: 1 dependencies of derivation '/nix/store/afn25avpf3r87d925431cpij0xawvgc3-nawk-20240311.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2lg0a0327wslq4d8dv20f9v6qfs8ixj4-noweb-2.13.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2xmchyivqkrmbfxqr3imfks6rpw84xls-review-shell.drv' failed to build
[...]
```

It seems, you forgot to update the `rev`.
