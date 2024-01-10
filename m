From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Wed, 10 Jan 2024 17:42:04 +0000
Message-ID: <264706.c1885325161@nixpkgs.nixlore.dev>
In-Reply-To: <264706@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#issuecomment-1885325161
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 264706` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- par2cmdline-turbo

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
	- N/A: No phase is overridden
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- N/A: No patch is applied
- [ ] patches that are remotely available are fetched rather than vendored
	- N/A: No patch is applied

# Possible improvements

## Commit message does not adhere to conventions

As stated by @Lurkki14, the commit message should be `par2cmdline-turbo: init at
1.1.0`, that is, without the `v` prefix, as it is shown in the [commit messages conventions for pkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

## Parallel building

I've added `enableParallelBuilding = true;` to the derivation and the project built without any issue. Any reason not to enable it?

## New upstream version

As stated by @Nanotwerp, upstream has released a [new version](https://github.com/animetosho/par2cmdline-turbo/releases/tag/v1.1.1), so this PR could bump its version to the newest one.

## `mainProgram` meta attribute

The derivation contains only one binary (`par2`), the other files in `bin/` are just symlinks to it. Hence, it could become the projects [`meta.mainProgram`](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram).
