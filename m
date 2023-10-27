From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to build: iproute2-6.5.0/etc': No such file or directory
Date: Fri, 27 Oct 2023 03:25:16 +0000
Message-ID: <263445.c1782229698@nixpkgs.nixlore.dev>
In-Reply-To: <263445@nixpkgs.nixlore.dev>
References: <263445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263445#issuecomment-1782229698
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @spacekitteh how did you fix this?

It looks like it'll probably be in unstable soon if you can wait.

It doesn't seem to have worked or I have some other bug, but you may have luck with what I tried doing:

### use a derivation directly from a nixpkgs pull request

#### add input

```nix
nixpkgs-iproute2-ifd.url = "github:nixos/nixpkgs/pull/242453/head";
```

#### taking advantage of lexical scoping to get at flake inputs from overlay (not sure how to do this without)

```nix
nixpkgs.overlays = [
  (final: prev: {
    iproute2 = flake.inputs.nixpkgs-iproute2-fix.legacyPackages.${final.stdenv.system}.iproute2;
  })
];
