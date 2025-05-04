From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich
Date: Sun, 04 May 2025 10:41:05 +0000
Message-ID: <404089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404089
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`services.immich.enable = true`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296089869

### Relevant log output

```console
error: builder for '/nix/store/80lhdlg4srf6z61c3rzyjh2q5pajba8j-immich-1.132.1.drv' failed with exit code 1;
       last 25 log lines:
       > npm error [esbuild] Failed to find package "@esbuild/linux-arm64" on the file system
       > npm error
       > npm error This can happen if you use the "--no-optional" flag. The "optionalDependencies"
       > npm error package.json feature is used by esbuild to install the correct binary executable
       > npm error for your current platform. This install script will now attempt to work around
       > npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
       > npm error
       > npm error [esbuild] Trying to install package "@esbuild/linux-arm64" using npm
       > npm error [esbuild] Failed to install package "@esbuild/linux-arm64" using npm: Command failed: npm install --loglevel=error --prefer-o
ffline --no-audit --progress=false @esbuild/linux-arm64@0.25.2
       > npm error npm error code ENOTCACHED
       > npm error npm error request to https://registry.npmjs.org/@esbuild%2flinux-arm64 failed: cache mode is 'only-if-cached' but no cached r
esponse is available.
       > npm error npm error A complete log of this run can be found in: /build/cache/_logs/2025-05-04T09_24_35_219Z-debug-0.log
       > npm error
       > npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.2.tgz"
       > npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.2.tgz": getaddrinfo EAI_AGAI
N registry.npmjs.org
       > npm error /build/server/node_modules/vite/node_modules/esbuild/install.js:275
       > npm error         throw new Error(`Failed to install package "${pkg}"`);
       > npm error               ^                                                                                                                     > npm error
       > npm error Error: Failed to install package "@esbuild/linux-arm64"
       > npm error     at checkAndPreparePackage (/build/server/node_modules/vite/node_modules/esbuild/install.js:275:15)
       > npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
       > npm error
       > npm error Node.js v22.14.0
       > npm error A complete log of this run can be found in: /build/cache/_logs/2025-05-04T09_23_57_550Z-debug-0.log
       For full logs, run:
         nix log /nix/store/80lhdlg4srf6z61c3rzyjh2q5pajba8j-immich-1.132.1.drv
```

### Additional context

aarch64 only (x86-64 builds fine)

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250429.46e634b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404089
