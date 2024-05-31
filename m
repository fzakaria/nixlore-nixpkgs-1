From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Fri, 31 May 2024 20:32:01 +0000
Message-ID: <314845.c2142939630@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2142939630
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After playing with this for a bit, I'm not really sure that this is a great idea. While the stdenv adapter does _seem_ to work, I'm not really confident in adding this to the the official list of adapters because I'm not convinced it's going to be applicable to most derivations and just add to the growing list of tech debt. There's also the question of how to override `stdenv.hostPlatform.libc` properly and whether `stdenv.parsed` should be adjusted, etc.

```nix
useMuslLibc = stdenv: let
  bintools = stdenv.cc.bintools.override { libc = pkgs.musl; };
  cc = stdenv.cc.override { inherit bintools; libc = pkgs.musl; };
  in stdenv.override (old: {
    inherit cc;
    allowedRequisites = null;
    mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
      NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -isystem ${pkgs.musl.dev}/include -B${pkgs.musl}/lib -L${pkgs.musl}/lib";
    });
  });
```

I still think `useMusl` is preferable to `pkgsStatic`. It's a really simple zero-dependency package to build and the flag has already been there for years. Though I'm happy to just use the override downstream and close this if there is disagreement.
