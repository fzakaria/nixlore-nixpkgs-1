From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 06 Jul 2025 11:49:46 +0000
Message-ID: <369997.c3041364771@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3041364771
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but we already have that.:
> 
> ```
> in bash
> ~ ❯ which python3.13
> /run/current-system/sw/bin/python3.13
> 
> in bash
> ~ ❯ realwhich python3.13
> /nix/store/41dlqw1yllcj3dv0nlqsdw23gcy6b372-python3-3.13.4-env/bin/python3.13
> 
> in bash
> ~ ❯
> ```
> 
> I don't see the issue?

I am not sure what's unclear. It is impossible to install both e.g. `python3.13` and `python3.12` packages at the same time due to the problems stated in the issue. It is therefore impossible to have both `python3.13` and `python3.12` executables next to each other in the shell. I need both a `python3.12` and a `python3.13` executable in my shell, since I need to interact with both on a regular basis. (actual version names are placeholders; the versions needed change all the time).
I would expect the `python3.12` package to install _only_ the `python3.12` binary, and _not_ the `python3` binary. I am perfectly capable of aliasing `python3` plain myself if need be. Likewise, I would expect the `python3.13` package to provide only the `python3.13` binary, and no `python3` alias out of the box. Really, from a nix perspective this should be _even more_ obvious because `python3` as a binary name is misleading since minor versions are often not interchangeable, and packages have minimum and maximum python requirements. A plain `python3` alias is error prone. To be honest, I feel disappointed this issue is treated so handwavingly by some community members in this discussion.

For now I have chosen to (begrudgingly) use homebrew for this task since none of the solutions I have tested so far with nix have worked.
