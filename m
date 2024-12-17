From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions-abbreviations-strategy: init at 1.1.1
Date: Tue, 17 Dec 2024 22:59:48 +0000
Message-ID: <365976.c2549830394@nixpkgs.nixlore.dev>
In-Reply-To: <365976@nixpkgs.nixlore.dev>
References: <365976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365976#issuecomment-2549830394
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to answer your questions:

> I see other ZSH plugins packaged with Nix using other `mkDerivation` arguments, like `strictDeps`, `dontConfigure`, `dontBuild`, whatever. The [relevant reference documentation](https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv) didn't go very in-depth into what each of these did, so I don't have any of them added here. If any of them are recommended, I'm happy to add them.

the `dont*` options disable the relevant phase from `mkDerivation`. In the instance of zsh plugins, there's no `configure` script nor any build step, so setting` dontConfigure` and `dontBuild` will skip those steps. Some steps simply skip themselves if they find they have nothing to do (IIRC `configurePhase` does that), while others fail the build if they can't do what they want to do.  
I'd say, if your package is building correctly, it's fine if you don't set `doneConfigure` etc...

As for `strictDeps`, it's useful if you're building "actual" packages which have build/runtime dependencies. It helps ensure that you configured `buildInputs` (i.e: binaries that run on the build host, for example `cmake` or `pkg-config`) and `nativeBuildInputs` (i.e: runtime dependencies that run on the target, usually libraries) correctly.

> I'm currently adding both the `.zsh` and the `.plugin.zsh` as build artifacts. The `.plugin.zsh` one just seems to call the other one, so I'm not sure if it's necessary.

It's expected by the plugin infrastructure of zsh, so we should package it.

> How can I test whether the package works on other platforms? `zsh-abbr` is marked with `platforms.all` while `zsh-autosuggestions` is only marked for `platforms.unix`, Should I be cross-compiling here?

What _I_ usually do is set it to what is reasonably supported by the package/what upstream claims to support. In the instance of a shell script, `all` is what I'd go for.
If it fails to build/is broken on some platforms, that can be fixed if and when it happens.

> I may be overusing `pname` for naming [...]

The packaging guidelines explicitly call out not using `pname` for such purposes. I understand your issue with the long name, but that's why we test and review packages :-).
