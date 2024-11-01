From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Fri, 01 Nov 2024 17:49:21 +0000
Message-ID: <352677.r2410589177@nixpkgs.nixlore.dev>
In-Reply-To: <352677@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#pullrequestreview-2410589177
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [ ] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

### Possible improvements

> Sadly they don't have special branches, tags, ... for versions. It just happens that the last version is 0.1.12.

According to [pkgs/README.md#versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

And seeing the version got bumped to 0.1.12 in an earlier [commit](https://github.com/sopa0/hyprsome/commit/c77b7d4b5309f4c0edcaea344ddb29cc947d3c48) at 2024-05-02 and you chose a later [commit](https://github.com/sopa0/hyprsome/commit/985e1a3b03b5118c98c03983f60ea9f74775858c) from 2024-05-20 the correct version would be `0.1.12-unstable-2024-05-20`.

Other than that it looks good:

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352677`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprsome

### Nice to have

Not required but maybe you could add [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook)?

If you do, this avoids calling with "--help" first:
```nix
  versionCheckProgramArg = "--version";
```
