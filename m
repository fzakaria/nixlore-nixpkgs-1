From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chicken-posix-extras from ugarit
Date: Wed, 19 Feb 2025 21:39:44 +0000
Message-ID: <373347.c2669820474@nixpkgs.nixlore.dev>
In-Reply-To: <373347@nixpkgs.nixlore.dev>
References: <373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373347#issuecomment-2669820474
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gotten this to work by placing this into `all-packages.nix`:

```nix
  ugarit = callPackage ../tools/backup/ugarit (let
    # pin gcc13, as gcc >= 14 causes errors. 
    chickenPackages_4Gcc13 = chickenPackages_4.override { 
      newScope = (lib.makeScope newScope (self: {
        stdenv = gcc13Stdenv;
      })).newScope;
    };
  in {
    inherit (chickenPackages_4Gcc13) eggDerivation fetchegg;
  });
```
I can make a PR out of it, but there is likely a better solution.
