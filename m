From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpn.fetchDeps: fetchDeps not rebuilding when packages updated for workspace package
Date: Wed, 09 Apr 2025 19:30:46 +0000
Message-ID: <397412.c2790790709@nixpkgs.nixlore.dev>
In-Reply-To: <397412@nixpkgs.nixlore.dev>
References: <397412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397412#issuecomment-2790790709
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

I could reproduce this, and I see the error message could be improved. For comparison, a similar scenario with `buildNpmPackage` results in a more informative error:
```console
> Validating consistency between /build/8xr8x8kv03b0ki1623xng8i2sj9b49zk-source/package-lock.json and /nix/store/5hz2gj4h14iyshdzcry25lnidnccpk1k-pnpm-fetch-deps-issue-repro-1.0.0-npm-deps/package-lock.json
> 12d11
> <         "left-pad": "^1.3.0",
> 15,21d13
> <     },
> <     "node_modules/left-pad": {
> <       "version": "1.3.0",
> <       "resolved": "https://registry.npmjs.org/left-pad/-/left-pad-1.3.0.tgz",
> <       "integrity": "sha512-XI5MPzVNApjAyhQzphX8BkmKsKUxD4LdyK24iZeQGinBN9yTQT3bFlCBy/aVx2HrNcqQGsdot8ghrjyrvMCoEA==",
> <       "deprecated": "use String.prototype.padStart()",
> <       "license": "WTFPL"
>
> ERROR: npmDepsHash is out of date
>
> The package-lock.json in src is not the same as the in /nix/store/5hz2gj4h14iyshdzcry25lnidnccpk1k-pnpm-fetch-deps-issue-repro-1.0.0-npm-deps.
>
> To fix the issue:
> 1. Use `lib.fakeHash` as the npmDepsHash value
> 2. Build the derivation and wait for it to fail with a hash mismatch
> 3. Copy the 'got: sha256-' value back into the npmDepsHash field
> 
```
We can make a similar error message, but I'm not sure about outputting the new hash here without the user rerunning the nix build. You can also manually rebuild `pnpmDeps` if you don't want to delete the current hash to obtain the new one (assuming you named the package `default`): `nix build .#default.pnpmDeps --rebuild`

This is also the case without workspaces and the `ERR_PNPM_NO_OFFLINE_TARBALL` error is coming from the [pnpm config hook](https://github.com/NixOS/nixpkgs/blob/a9e072721c7d9c7e6c7276c40b9f7dc879525ebc/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh#L47-L51).

Unfortunately the `pnpm-lock.yaml` file is not in `pnpmDeps`, so showing a fancy a diff is not possible without invalidating all of our current hashes. However when the command fails, we can easily display a generic message, like try to set `pnpmDeps.hash` to an empty string and rerun the command.

I made a repo for reproducing this error with pnpm and npm (on different branches): https://github.com/gepbird/pnpm-fetch-deps-issue-repro
