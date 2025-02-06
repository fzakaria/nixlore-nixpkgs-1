From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: use `targetPlatform` to detect `pkgsLLVM`, unbreak with LLVM and musl
Date: Thu, 06 Feb 2025 16:11:17 +0000
Message-ID: <379632.c2640278490@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632#issuecomment-2640278490
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically lol, I was just having some trouble with trying to extend the current stdenv with some of those variables -- it's the same as what happens with packages evaluated from `pkgsLLVM.pkgsMusl` now AFAICT

This PR will continue to work with
```nix
import <nixpkgs> {
  localSystem.system = "x86_64-linux";
  crossSystem = {
    config = "x86_64-unknown-linux-musl";
    useLLVM = true;
    linker = "lld";
  };
  config = { };
  overlays = [ ];
}
```
But I'm not sure how we can make this buildable again directly 🤷
