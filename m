From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 02 Feb 2024 23:50:24 +0000
Message-ID: <262107.c1924914397@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1924914397
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fascinating--I cannot repro using bare `nix-build -A sbcl`. It finds `env` just fine here on a relatively simple nixos VM.
> 
> This is via Rosetta? Although it should not be easy to affect this…

No I'm running x86_64 NixOS in an emulated qemu VM via UTM (host is aarch64-darwin yes, but no rosetta, this is emulation)

Is it actually the same error you're getting, that shell script (the test ending in `.sh`)? Or is a `.lisp` test that is failing for you?

> > Tangent: with `bootstrapLisp` being overridable you can do:
> 
> Well, it is also good to have faster Hydra builds afterwards! (But thanks)

Fair. I tried ECL back when I introduced source only building but it wasn't as cross-platform reliable as CLISP so I gave up. Could have another look.

Do you happen to know how golang does it? Iirc their compiler is bootstrapped using version `n-1` (iow the source code for the compiler is allowed to use features that were introduced one minor version ago), so you get this long chain of compilers from a version long-long ago that was written in C. If they have a nice model for that we could technically do the same with sbcl...?
