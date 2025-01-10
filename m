From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 10 Jan 2025 20:29:26 +0000
Message-ID: <303849.c2584032087@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2584032087
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be reduced down to this:

```
% nix-instantiate --eval --strict -E 'with import ./. {}; let result = lib.systems.elaborate { config = "x86_64-unknown-linux-musl"; isMusl = false; }; in { inherit (result) config libc; }'
{ config = "x86_64-unknown-linux-musl"; libc = "glibc"; }
```

Imho, this is an existing bug in `lib.systems.elaborate`, that we're uncovering here. It doesn't return a valid system, because it doesn't know which of config or isMusl to take as the source of truth.
