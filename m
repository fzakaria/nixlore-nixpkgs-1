From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader: man page missing
Date: Wed, 29 Jan 2025 17:06:46 +0000
Message-ID: <377042.c2622220618@nixpkgs.nixlore.dev>
In-Reply-To: <377042@nixpkgs.nixlore.dev>
References: <377042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377042#issuecomment-2622220618
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elfenermarcell Your assessment is correct!
 
> most of the nix package would need be changed to use the git repo since the release tarball contains aditional files

The bundle especially contains the fully vendored quicklisp setup. Without it, i.e. building from `upstream`'s master branch / the `tar.gz.` of the release, you need to provide this through an extended `sbcl` [(documentation)](https://nixos.org/manual/nixpkgs/stable/#lisp). `pgloader` also expects certain paths to exist in the [Makefile](https://github.com/dimitri/pgloader/blob/master/Makefile), so probably the whole buildPhase needs to be custom, disregarding the `Makefile` or heavily patching the directories prior to that.

If someone else wants to do it, feel free as I won't have the time to dive into this topic at this time.
