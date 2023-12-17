From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `klipper-firmware` fails to build when compiling for `avr` target
Date: Sun, 17 Dec 2023 03:29:19 +0000
Message-ID: <271063.c1859026735@nixpkgs.nixlore.dev>
In-Reply-To: <271063@nixpkgs.nixlore.dev>
References: <271063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271063#issuecomment-1859026735
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH. Yeah. So, that's totally my fault. Looks like I accidentally added the version pinning to my _global overlays_ (all nixpkgs versions) instead of just the default one, and that propagated down my entire system derivation & dispatch system. Whoopsie. I guess the bug was too reproducible across all my systems for me to notice! :P

On another note, thank you for that `nix shell nixpkgs/8cfef69#klipper-genconf` command you mentioned. I wasn't aware `build/shell/run` would work against `nixpkgs` like that. For some reason, when heading with `github:` gives the following:

```
nix build github:nixpkgs/8cfef69#klipper-genconf
error:
       … while fetching the input 'github:nixpkgs/8cfef69'

       error: unable to download 'https://api.github.com/repos/nixpkgs/8cfef69/commits/HEAD': HTTP error 404

       response body:

       {
         "message": "Not Found",
         "documentation_url": "https://docs.github.com/rest/commits/commits#get-a-commit"
       }
```

Super weird.
