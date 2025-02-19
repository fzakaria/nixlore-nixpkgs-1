From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.cffi: remove unnecessary Darwin patch (attempt 2)
Date: Wed, 19 Feb 2025 08:55:41 +0000
Message-ID: <382404.c2667957116@nixpkgs.nixlore.dev>
In-Reply-To: <382404@nixpkgs.nixlore.dev>
References: <382404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382404#issuecomment-2667957116
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like it broke the x64 darwin python build:

https://hydra.nixos.org/build/290087878/nixlog/2/tail

```
./Modules/_ctypes/callbacks.c:419:18: error: call to undeclared function 'ffi_prep_closure'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
        result = ffi_prep_closure(p->pcl_write, &p->cif, closure_fcn, p);
                 ^
```
