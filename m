From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sat, 24 Aug 2024 09:17:44 +0000
Message-ID: <335666.c2308248386@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2308248386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-v` check doesn't fully work, yet. For example `boost` sets `patchFlags = [];`. The previous behavior was that `patchFlags` in `pkgs/stdenv/generic/setup.sh` would fall back to `-p1` in this case, but with the `-v` test it's not anymore.

My observation:
- without structuredAttrs, `patchFlags = []` results in `patchFlags=""` (empty string) in bash.
- with structuredAttrs it results in `patchFlags=()` (empty array) in bash.
- `-v` treats an empty array as not set, but an empty string as set.

Just removing the `patchFlags = []` from boost should work, but there is this, which would need different treatment:
```
pkgs/build-support/go/module.nix:    patchFlags = finalAttrs.patchFlags or [ ];
```

I'm currently looking into how I can fallback to the default better.
