From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: fix submodule fetching
Date: Mon, 20 Nov 2023 09:20:28 +0000
Message-ID: <268557.c1818528763@nixpkgs.nixlore.dev>
In-Reply-To: <268557@nixpkgs.nixlore.dev>
References: <268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268557#issuecomment-1818528763
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, okay I see that won't work either. I was taking a look around at some similar issues earlier and came up with the following that seems to work:
> 
> [master...jnsgruk:nixpkgs:fix-multipass-build-submodule-fail](https://github.com/NixOS/nixpkgs/compare/master...jnsgruk:nixpkgs:fix-multipass-build-submodule-fail)

Aaand I've got a different hash trying to build that locally **twice** :smile: 

```
error: hash mismatch in fixed-output derivation '/nix/store/n2lr32ky8f25f67jzrxzzx5wp2ip03nm-source.drv':
         specified: sha256-L2B1obutp18HALRDupwTfFig67C/TOOBS8usFmIktsQ=
            got:    sha256-c+RuK0jso+g3EYd/pMk4BEiU7dQ8fI4tSqWjK4biFNs=
error: 1 dependencies of derivation '/nix/store/gb606ni5jclylbla1lsp6bcj7nli93hy-multipass-1.12.2.drv' failed to build
```
```
error: hash mismatch in fixed-output derivation '/nix/store/n2lr32ky8f25f67jzrxzzx5wp2ip03nm-source.drv':
         specified: sha256-L2B1obutp18HALRDupwTfFig67C/TOOBS8usFmIktsQ=
            got:    sha256-LujAKkmYqh6e1sTkfTnqagd0iqv3paLVUeN5Uc1in64=
error: 1 dependencies of derivation '/nix/store/gb606ni5jclylbla1lsp6bcj7nli93hy-multipass-1.12.2.drv' failed to build
```
