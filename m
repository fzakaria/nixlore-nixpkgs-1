From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Fri, 25 Apr 2025 10:18:09 +0000
Message-ID: <399404.c2830008781@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2830008781
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that should be addressed IMO:

There are certain node modules that cannot be rebuilt without the network, but have an `install` or `rebuild` script that runs automatically when running `yarn install`.
Some, like `@electron/get` have an env var to disable it, (e.g. `ELECTRON_SKIP_BINARY_DOWNLOAD`,) but other packages might not.

`yarn install` can take the `--mode=skip-build` flag to not run the scripts automatically.

There should be a way to access this behaviour, maybe there should be a `yarnInstallFlags` array.

---

for reference, `npmHooks.npmConfigHook` does something like this:
```bash
npm ci --ignore-scripts $npmInstallFlags $npmFlags
patchShebangs node_modules
npm rebuild $npmRebuildFlags $npmFlags
```
(To solve the problem mentioned above, we could add `--ignore-scripts` to `npmFlags` or `npmRebuildFlags` to make the last line essentially a NOOP)
