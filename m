From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Fri, 10 May 2024 23:37:15 +0000
Message-ID: <310474.c2105383601@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2105383601
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, disregard the approval above: there's another hash mismatch (two, actually). Honestly, if this cannot build reliably due to network/firewall issues, I doubt this can pass Hydra. Ideally, this should always build, no matter what the specific network conditions are. 

If the source is unreliable, then we need a better source for this to be accepted into Nixpkgs, especially since this is an unfree package, which means the deb file cannot be cached by Hydra, which then further means that this package is almost impossible to build correctly if this keeps happening.

```
error: hash mismatch in fixed-output derivation '/nix/store/f1gr1gml1bd7jw6f86k2jf53pjv5f20d-todesk-v4.7.2.0-amd64.deb.drv':
         specified: sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=
            got:    sha256-8UmDHZpq3cytQsSe60hGFfi9zJTHiTFcL5gVfpPitKE=
```
```
error: hash mismatch in fixed-output derivation '/nix/store/f1gr1gml1bd7jw6f86k2jf53pjv5f20d-todesk-v4.7.2.0-amd64.deb.drv':
         specified: sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=
            got:    sha256-V1Y1QOhZ58dszvzy+iyJM5D8IViTLtVPc7hZAL/EQ9A=
 ```
