From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Sun, 31 Dec 2023 17:33:32 +0000
Message-ID: <275214.c1873002010@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1873002010
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> minimal-bootstrap still won't be zero-binary though will it? And as long as it isn't there will still be an argument that it should be marked as non-source.

I'm not sure. It's bootstraped from [this file](https://github.com/oriansj/bootstrap-seeds/blob/master/POSIX/x86/hex0_x86.hex0) which is a binary but I thought it's also a source code.

> My thinking for mechanisms to handle bootstrap packages would be to have a wrapper function of some sort (forBootstrap ?) that would override-away the wrapped derivation's sourceProvenance and possibly also attempt some assertions that the package isn't being referenced in the output (impossible to make this bulletproof obviously).

I thought we can add a bootstrapBinary sourceProvenance and convert the sourceProvenance to it in the wrapper.
