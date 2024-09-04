From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Wed, 04 Sep 2024 19:03:03 +0000
Message-ID: <302759.c2329776255@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2329776255
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev @teto 

Just pulled and ran this PR. The build passes fine but the runtime blows up with an error 

```
node:internal/modules/cjs/loader:1148
  throw err;
  ^

Error: Cannot find module '/nix/store/mfiy2g44i2lxmj9rdxns3zhvqdf4cv81-playwright-core-1.46.0/package/cli.js'
    at Module._resolveFilename (node:internal/modules/cjs/loader:1145:15)
    at Module._load (node:internal/modules/cjs/loader:986:27)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:174:12)
    at node:internal/main/run_main_module:28:49 {
  code: 'MODULE_NOT_FOUND',
  requireStack: []
}
```

Just reviewed the locations and code and it seems like ```cli.js``` is no longer found in ```/package/cli.js``` but instead it's jut in the top level directory.

The following is the fix in ```playwright/default.nix```:

```diff
# Set the correct driver path with the help of a patch in patches
substituteInPlace playwright/_impl/_driver.py \
  --replace-fail "@node@" "${lib.getExe nodejs}" \
-  --replace-fail "@driver@" "${driver}/package/cli.js"
+  --replace-fail "@driver@" "${driver}/cli.js"
```

maybe in the future we should add a simple test that runs ```playwright --version``` after build.
