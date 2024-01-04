From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Thu, 04 Jan 2024 23:54:11 +0000
Message-ID: <272264.c1877920013@nixpkgs.nixlore.dev>
In-Reply-To: <272264@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#issuecomment-1877920013
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 272264` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- reaction

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
    - `agpl3` is [deprecated](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206). The project seems to use [`agpl3Plus`](https://framagit.org/ppom/reaction/-/blob/ec60a3d50672685f37c6c3d9018fff213a961f88/LICENSE#L637)
- [X] `meta.platforms` is set
    - Set by [`buildGoModule`](https://github.com/NixOS/nixpkgs/blob/1578564b07edbff2e6c02a5815c04bc86a1a7293/pkgs/build-support/go/module.nix#L297)
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
    - N/A: No phase is overriden
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
    - N/A: No patch is applied
- [ ] patches that are remotely available are fetched rather than vendored
    - N/A: No patch is applied

# Possible improvements

## `agpl3` is [deprecated](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206): It should be changed

It should be changed to either `agpl3Only` or `agpl3Plus`. As mentioned above, the project seems to use the [latter](https://framagit.org/ppom/reaction/-/blob/ec60a3d50672685f37c6c3d9018fff213a961f88/LICENSE#L637).

## `ip46tables` `PATH` availability: Possible usage for `wrapProgram`  (OPTIONAL)

Usually when packages depend on other packages being available on `PATH` a wrapper function is used. For instance, the `postInstall` hook could be turned into the following, after adding the `makeWrapper` pattern to `nativeBuildInputs`:
```nix
postInstall = ''
  wrapProgram $out/bin/reaction \
    --prefix PATH : "${lib.makeBinPath [ip46tables]}"
'';
```
