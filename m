From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 10 Jan 2025 07:29:49 +0000
Message-ID: <303849.c2581958970@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2581958970
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I do this and get the expected result:

```
nix-repl> pkgs = import ./default.nix { }

nix-repl> pkgs.pkgsMusl.stdenv.hostPlatform.libc
"musl"
```

Not familiar too much with `lib.nixosSystem`, yet. That's flake-specific, right?

Unfortunately, `nix repl github:wolfgangwalther/nixpkgs/compose-pkgs-sets` doesn't work with my version of lix. Seems to be a newer nix feature to pass a github reference like that to repl?
