From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Mon, 08 Jan 2024 21:16:39 +0000
Message-ID: <267320.c1881834421@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1881834421
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://rollupjs.org/migration/, I have tried to override the `rollup` package with `@rollup/wasm-node`, but unfortunately it didn't work.

Things I've tried:

1. In `package.json` I had the following:
```
  "pnpm": {
    "overrides": {
      "rollup": "npm:@rollup/wasm-node",
      "semver@<7.5.2": ">=7.5.2"
    }
  }
```
And generated the `pnpm-lock.yaml` file, from which a different `yarn.lock` was generated. The error message is now:
```
yarn run v1.22.19
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
$ vite build --base=/BASE_PATH
warning Cannot find a suitable global folder. Tried these: "/usr/local, /homeless-shelter/.yarn"
node:internal/modules/esm/resolve:844
  throw new ERR_MODULE_NOT_FOUND(packageName, fileURLToPath(base), null);
        ^

Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'rollup' imported from /nix/store/7zn15f2zjhhah7g0i9m5bv4qkng5rb3v-woodpecker-ci-modules-2.0.0/node_modules/vite/dist/n>
    at packageResolve (node:internal/modules/esm/resolve:844:9)
    at moduleResolve (node:internal/modules/esm/resolve:901:20)
    at defaultResolve (node:internal/modules/esm/resolve:1121:11)
    at ModuleLoader.defaultResolve (node:internal/modules/esm/loader:396:12)
    at ModuleLoader.resolve (node:internal/modules/esm/loader:365:25)
    at ModuleLoader.getModuleJob (node:internal/modules/esm/loader:240:38)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/module_job:85:39)
    at link (node:internal/modules/esm/module_job:84:36) {
  code: 'ERR_MODULE_NOT_FOUND'
}
```
2. In `frontend.nix` I have set the following:
```
  packageResolutions = {
    rollup = "npm:@rollup/wasm-node@*";
  };
```
The error becomes:
```
       last 10 log lines:
       > Running phase: configurePhase
       > Running phase: buildPhase
       > yarn config v1.22.19
       > success Set "yarn-offline-mirror" to "/nix/store/dq1fwyfv1j9k3x6cwzrwc9r9p07smh1i-offline".
       > Done in 0.02s.
       > yarn install v1.22.19
       > [1/4] Resolving packages...
       > error Couldn't find any versions for "@rollup/wasm-node" that matches "*" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       > 
```
