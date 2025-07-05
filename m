From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sat, 05 Jul 2025 09:56:53 +0000
Message-ID: <419604.c3038652471@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3038652471
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the current version, I'm getting the following build error on both x86_64-linux and aarch64-darwin:
> 
> ```
> error: builder for '/nix/store/cnc3w1jzjc5f57mnm2qpdva8bny6p83y-opencode-node_modules-0.1.185.drv' failed with exit code 1;
>        last 11 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/px7ziy0kpds29mh0ih46ab9lagp14py8-source
>        > source root is source
>        > Running phase: patchPhase
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: buildPhase
>        > bun install v1.2.17 (282dda62)
>        > Resolving dependencies
>        > Resolved, downloaded and extracted [115]
>        > error: lockfile had changes, but lockfile is frozen
>        > note: try re-running without --frozen-lockfile and commit the updated lockfile
>        For full logs, run:
>          nix log /nix/store/cnc3w1jzjc5f57mnm2qpdva8bny6p83y-opencode-node_modules-0.1.185.drv
> error (ignored): error: cannot unlink "/private/tmp/nix-build-opencode-tui-0.1.185-go-modules.drv-1/go/pkg/mod/github.com": Directory not empty
> error: 1 dependencies of derivation '/nix/store/lywywsgbyx94s7ix05wxhv4n6qysrn1c-opencode-0.1.185.drv' failed to build
> ```
> 
> [As per the bun documentation](https://bun.sh/docs/cli/install):
> 
> > For reproducible installs, use --frozen-lockfile. This will install the exact versions of each package specified in the lockfile. **If your package.json disagrees with bun.lock, Bun will exit with an error. The lockfile will not be updated.**
> 
> I observed that in v0.1.185:
> 
>     * bun.lock includes the dependency `@types/bun` at [version `1.2.17`](https://github.com/sst/opencode/blob/v0.1.185/bun.lock?rgh-link-date=2025-07-04T07%3A09%3A08Z#L56)
> 
>     * opencode's package.json uses `@types/bun` at [version `latest`](https://github.com/sst/opencode/blob/v0.1.185/packages/opencode/package.json?rgh-link-date=2025-07-04T07%3A09%3A08Z#L21).
> 
> 
> I did a `bun install` to create a new lockfile and compared it with the existing one: the new lockfile uses `1.2.18` while the old uses `1.2.17`. Perhaps this is a case where "your package.json disagrees with bun.lock", as package.json's `latest` in this case is now `1.2.18`, disagreeing with bun.lock's `1.2.17` and causing `--frozen-lockfile` to fail, but I'm not sure. This may also help explain the inconsistent `node_modules` hashes earlier in PR, though it doesn't seem like this dependency [has released new versions often enough](https://www.npmjs.com/package/@types/bun?activeTab=versions) to explain the frequency of that issue.

Upstream updated the lockfile. Thus, this issue is fixed in 0.1.194.
