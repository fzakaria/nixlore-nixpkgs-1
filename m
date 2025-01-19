From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Sun, 19 Jan 2025 17:15:38 +0000
Message-ID: <370251.c2600948337@nixpkgs.nixlore.dev>
In-Reply-To: <370251@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#issuecomment-2600948337
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * `boost.withPython`: Takes a `python` derivation as well and produces a `symlinkJoin`-style derivation containing a `boost-python` lib together with the rest of the boost libraries.
> 
> Is this a convenience, or actually required to deal with some build systems? I would prefer to skip it if the former.

Depends on how you define convenience, without that some packages would need to be patched to support boost libs that are spread out across multiple filesystem paths. I believe I only used it for packages that actually need it.

> I like the idea of splitting it. I wonder if it makes sense to scope it under `python3Packages` rather than passing a Python as an argument? But since this isn’t itself a Python library, I guess that might not make sense.

There is actually a `boost-python` attribute in `python3Packages` as an alias for `boost.pythonLib python` now. If you need a non-default boost-python you still need to go through the top-level `boost` attribute tho.
