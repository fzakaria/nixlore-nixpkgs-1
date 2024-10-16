From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 16 Oct 2024 00:43:52 +0000
Message-ID: <268378.c2415406718@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2415406718
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reply to all of the preceding messages yet, but regarding the very last one:

1. https://github.com/NixOS/nixpkgs/issues/268736 is about the "global" config option (`nix-build "<nixpkgs>" --arg config { rocmSupport = true; } -A ...`) and nix eval errors (trivially fixable, I expect)
2. `torchWithRocm` is actually currently (last I checked) broken because it needs hipBLASLt: https://github.com/NixOS/nixpkgs/issues/197885 (shouldn't be hard, but not trivial)
3. the overlay you're building maybe coudl be just `fi: pre: { pythonPackagesExtensions = pre.pythonPackagesExtensions ++ [ (py-fi: py-pre: { torch = fi.torchWithRocm; }) ]`;  if `torchWithRocm` is defined as `torch.override` and causes infinite recursion (I forget if it is) maybe you could just copy-paste the whole callPackage expression from `python-packages.nix` (if you're using channels/impure eval it's `callPackage <nixpkgs/pkgs/development/python-modules/torch> { /* stuff from torchWithRocm callPackage expr */ }`

If that looks messy it's because this stuff needs more love and more refactoring
