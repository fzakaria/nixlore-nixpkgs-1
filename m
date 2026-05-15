From: "luvcie" <luvcie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Fri, 15 May 2026 21:46:29 +0000
Message-ID: <376299.c4463917655@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-4463917655
X-GitHub-Login: luvcie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I tried this on my own bun project ([starmie-cli](https://github.com/luvcie/starmie-cli)) which is a small CLI with just `@pkmn/sim` and 4 transitive dependencies (no native modules, no catalog, no peer dependencies). I thought a small one might be useful since most of the testing here has been on bigger packages.

Env: nixpkgs at `77139725dce1a5eb6a364d54aa12d7cb8524dced` (bun-hooks branch), bun 1.3.11, x86_64-linux, sandbox on.

A couple of things I ran into.

`hash =` in the docs doesn't actually trigger FOD. The docs in `doc/languages-frameworks/javascript.section.md` show:

```nix
bunDeps = bun.fetchDeps {
  inherit (finalAttrs) pname version src;
  hash = "..."; # clear this and generate a new one
};
```

If you write it like that the build runs without network access and bun fails immediatly:

```
error: FailedToOpenSocket downloading tarball @pkmn/sim@0.10.8
error: ConnectionRefused downloading tarball @pkmn/sets@5.2.0
...
```

The derivation produced by `bun.fetchDeps { ...; hash = "sha256-AAA..."; }` has no `outputHash` set, so it's not actually a FOD and the sandbox blocks network. Looks like `lib.extendMkDerivation` doesn't map `hash` to `outputHash` here.

Switching to `outputHash = "..."; outputHashAlgo = "sha256";` makes the fetch work fine.

Probably either map `hash` to `outputHash` somewhere in `extendDrvArgs`, or update the doc example to use `outputHash`. I saw @RossSmyth mention "just accept hash" further up which would be the nicer fix.

Once the fetch part works, the configHook fails with:

```
cp: cannot stat '/build/source/pokescope-0.1.0-bun-deps.tar.gz': No such file or directory
```

Same symptom as [#3632939109](https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3632939109) I think.

The hook does:

```bash
unpackFile "$bunDeps"
bunDepsCopy="$(realpath "$(stripHash "$bunDeps")")"
...
cp -Tr "$bunDepsCopy" "$BUN_INSTALL_CACHE_DIR"
```

But the tarball is built with `tar -czf $out -C $BUN_INSTALL_CACHE_DIR .`, so the contents are at the root of the archive (no wrapper directory). After `unpackFile`, the cache contents are already in cwd, but `stripHash "$bunDeps"` just returns the tarball's basename (`pokescope-0.1.0-bun-deps.tar.gz`) and `realpath` of that points to a file that doesnt exist. So cp fails.

Two ways out I can think of:
- tar the cache into a wrapper directory in fetchDeps (so the stripHash name actually matches a directory after unpack)
- or skip the realpath/stripHash part entirely and just copy from cwd, since `unpackFile` already put everything there

I went with the second one locally by inlining the configHook logic in a custom `configurePhase` (basically `tar -xzf $bunDeps -C $BUN_INSTALL_CACHE_DIR && bun install --registry=http://localhost --ignore-scripts --linker=isolated --omit=dev --frozen-lockfile`) and the rest of the build works fine.

Reproducibility looked fine on the same machine. Ran the dependencies tarball three times (deleted the output between runs) and once via `nix-store --realise --check`, got the same `sha256-7r0CTrUO+bKgzXgYij1Gq+9ycbCsoQJzPQKz1R1wMvw=` each time. I didn't test cross-machine so this is way less solid than the cup-docker cross-machine experiments earlier in the thread.

Also, pokescope's dependency tree doesn't include `update-browserslist-db` so the peer-dependency `.bin` symlink issue from [#4369911188](https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-4369911188) can't fire here, and with only 5 packages there isn't realy enough going on to hit the `.npm` timestamp non-determinism @soyouzpanda was looking at. Doesn't really say anything about the bigger reproducibility issues, just a small case where those edge cases don't come up.

oh and also, the docs show `bunInstallFlags` as an arg to `bun.fetchDeps`:

```nix
bunInstallFlags = [ "--shamefully-hoist" ];
bunDeps = bun.fetchDeps {
  inherit (finalAttrs) bunInstallFlags;
};
```

But in `pkgs/by-name/bu/bun/hooks/default.nix` the arg name on `fetchDeps` is actually `installFlags`. `bunInstallFlags` only gets read by the configHook (at install time, not fetch time). Probably just want to rename one so they match.

Flake I used for the test: https://github.com/luvcie/starmie-cli/tree/spike/bun-fetchdeps
