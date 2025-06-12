From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Thu, 12 Jun 2025 01:04:27 +0000
Message-ID: <415892.c2964676127@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2964676127
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs` uses actual bash types rather than stringifying everything. https://nix.dev/manual/nix/2.28/language/advanced-attributes.html#adv-attr-structuredAttrs

But `mkShell` or whatever build helper in turn needs to be treating the arrays as arrays, if it reads those values as strings then you still have an issue.
