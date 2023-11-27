From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kor: initial at 0.3.0
Date: Mon, 27 Nov 2023 19:01:46 +0000
Message-ID: <267199.r1751161051@nixpkgs.nixlore.dev>
In-Reply-To: <267199@nixpkgs.nixlore.dev>
References: <267199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267199#pullrequestreview-1751161051
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kor

- [ ] package path fits guidelines
	- The new `pkgs/by-name` directory is preferred to the old category
	hierarchy --- see [here](https://github.com/NixOS/nixpkgs/blob/491af1f1cc28df11dfbff049da4134c37d58aee9/pkgs/by-name/README.md?plain=1#L1)
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
	- Set by [`buildGoModule`](https://github.com/NixOS/nixpkgs/blob/4fc20754d8798adfb6570a0b33af022b7d2360da/pkgs/build-support/go/module.nix#L296)
- [X] `meta.maintainers` is set
- [ ] `meta.mainProgram` can be and is provided
	- The package provides one binary, `kor`; it may be set as the
	`meta.mainProgram` attribute
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [X] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

# Possible Improvements

1. The project should be on `pkgs/by-name/ko/kor/package.nix`. By doing this,
   the addition to `pkgs/all-packages.nix` may be removed.
1. The expected binary of the project seems to be `$out/bin/kor` --- as it may
   be seen from `tree`'s output below. So, it should be its `meta.mainProgram`.
	```console
	[user@hostname:~/nixpkgs]$ tree ./result # after `nix-build -A kor`
	result/
	└── bin
		└── kor

	2 directories, 1 file
	```
1. The check phase may be simplified by adding the following and removing the
   `checkPhase` override:
	```nix
	preCheck = ''
	  HOME="$(mktemp -d)"
	  export HOME
	'';
	```
1. The `kor` project had a [release](https://github.com/yonahd/kor/releases/tag/v0.3.0) in the meanwhile. It may be worth it to bump the version to it.
