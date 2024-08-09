From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 09 Aug 2024 11:16:46 +0000
Message-ID: <324911.c2277720444@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2277720444
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels like you didn't read what i was saying.. to repeat that:
> 
> It's passing in the current form **BECAUSE** you are ignoring the nix-substitution value as an issue, **IF** you replace the value with e.g. `something` it will show you the reported error, **THUS** why i was pointing out that **shellcheck will pass a lot of things, if you use it wrong**
> 
> (not to sound aggressive or rude just trying to make it more understandable)
>
> `runtimeEnv` is a sub-attribute of `writeShellApplication` that lets you pass environmental variables to the shell script application, i like to think of it as a translator between nix variables to shell.
> ```nix
> { some = "nix nonsense"; }
> ```
> 
> So you can use it to parse some of the nix-specific variables to the shell script.

I'll try not to read too much into that. I'll be using runtimeEnv now, as it is indeed a very clever solution, but I would appreciate it if you didn't treat me that badly when reviewing this PR. A little curtesy and diplomacy goes a long way!

> I feel strongly about it and in general am very dissapointed in nixpkgs developers from ignoring the point i was making in #133088 as i rage-quitted on GNU Guix as the overall code quality in 2021 made it unusable for NiXium [including my implementation for Volt Europa](https://git.dotya.ml/OpenVolt) at the time (nixiumops-fork and grilumops on guix to today's NiXium). It got much better over the years, but submitting the code that i complained about feels like major step back and repeating bad practices. Ideally i would like that managed NiXium-style where if you have a huge shell script then it should be a [separate shell file](https://github.com/NiXium-org/NiXium/blob/41a245009dc543c08ed7dd0b3be55958b6921167/tasks/administration/build/tasks-build.sh) that [is loaded via `writeShellApplication`](https://github.com/NiXium-org/NiXium/blob/41a245009dc543c08ed7dd0b3be55958b6921167/tasks/administration/build/default.nix#L23) so that it's actually maintainable instead of submitted a code that is already half bit-rotted as making long shell scripts that are interpreted via nix is stupidity in the long-term imho.

Look, your infrastructure is great and all, but I adhere to *Nixpkgs* conventions, not *Nixium* ones. If you can convince the greater Nixpkgs community to enforce POSIX `sh`, then great, but so far, you [have not](https://github.com/NixOS/nixpkgs/issues/133088#issuecomment-1048111629), and I'm not sacrificing my sanity and the future of the Xen packages with changes of dubious benefit. As soon as Lanzaboote is merged, this will all be gone anyway.

> That's a bad approach as i don't think that there are any plans on merging lanzaboote to upstream nixpkgs

No. https://github.com/NixOS/nixpkgs/pull/263713

> and it seems that it's treated as the de-factor part of nixpkgs already with all needed functionality implemented.

No. https://github.com/nix-community/lanzaboote/issues

> So it shouldn't be treated as work in progress project, but rather as solution that is available to be used.

```bash
grep "version =" $(find -type f) | head -n 1
./rust/uefi/Cargo.lock:version = "0.4.1"
```

"finished solutions" don't use 0.x.x SemVer. So, again, no.

> That's false, POSIX shell has `$@` array that you can modify and utilize e.g. i used it in https://github.com/Klipper3d/klipper/pull/6648/files#diff-1730ef6f30fcabc3ecb1c4a4840f96cd930d193023503c1bf11ca2298760dfc9R21-R47

Using $@ as an array is nonsensical. I won't resort to that.

> Note that in general arrays make shell scripts inherently more complex than they have to be and in general should be avoided, if your code needs more than 1 array then it should be rewritten to be less complex and thus more maintainable.

Rewriting this to use fewer arrays would make it more complex. Arrays are helpful features that store data, which means I can write less code if I use arrays instead of POSIX `sh` hacks.

> If you understand `bash` then you already understand `sh`, it's trivial to rewrite that into a POSIX sh and if you get stuck with any feature or need help with anything then refer to `irc.libera.chat#bash` for help. They will be happy to help you especially if you integrate the shell management as proposed so that they can just easily review a pure shell that has variables parsed to it instead of trying to figure out how nix handles it.

That was mostly w.r.t `python` vs templated `bash`. Sure, this could be pure `sh`, but the benefit to porting is minimal, and the fact I'd no longer store the boot entries in arrays is sort of a dealbreaker, as it'd make the code unnecessarily complex as I scramble to use POSIX `sh` hacks to reimplement the same behaviour.

> FWIW my solution would be a scheme language e.g. Chez, but modern developers are too spoiled by C-like syntax and act childish whenever i show up with parentesis and emacs.

Using some language nobody has ever heard of will quadruple the amount of work I need to do, and will also mean nobody else will want to maintain this, out of fear of the all-consuming and `(absolutely (non(sensical)))` emacs syntax. Lanzaboote and Rust are the way to go here.
