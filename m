From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-kes: Init at 2025-03-12T09-35-18Z
Date: Sun, 04 May 2025 13:16:20 +0000
Message-ID: <403852.r2813325431@nixpkgs.nixlore.dev>
In-Reply-To: <403852@nixpkgs.nixlore.dev>
References: <403852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403852#pullrequestreview-2813325431
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] ~~`meta.platforms` is set~~
- [ ] ~~`meta.maintainers` is set~~
- [x] `meta.mainProgram` is set, if applicable.
- [ ] ~~build time only dependencies are declared in `nativeBuildInputs`~~
- [x] source is fetched using the appropriate function
- [ ] ~~the list of `phases` is not overridden~~
- [ ] ~~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

## Possible improvements

See suggested changes.

## Comments

I have a feeling that this should be under `ke/kes`.

Also, I found out that `kes -v` reports an `<unknown>` version. Sadly, this doesn’t seem to be easily fixable since [the project relies on the `buildvcs` flag](https://github.com/minio/kes/blob/v0.24.0/.goreleaser.yml#L36) and [sets the default version in a constant](https://github.com/minio/kes/blob/v0.24.0/internal/sys/build.go#L28) instead of a variable (ie. it cannot be overridden by the `-X` flag).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minio-kes
