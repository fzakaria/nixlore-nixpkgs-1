From: "danielfrankcom" <danielfrankcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: importNpmLock config hook fails because "cache mode is 'only-if-cached' but no cached response is available"
Date: Tue, 12 Aug 2025 16:59:22 +0000
Message-ID: <408720.c3180223459@nixpkgs.nixlore.dev>
In-Reply-To: <408720@nixpkgs.nixlore.dev>
References: <408720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408720#issuecomment-3180223459
X-GitHub-Login: danielfrankcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having this issue too and just dug into it a bit.

In my case, the `package-lock.json` was including the `downlevel-dts` package as a transitive dependency, which has a [direct dependency](https://github.com/sandersn/downlevel-dts/blob/c6cfd171a7c3e957fca9d467be3519d36ef7c142/package.json#L21) on `typescript@next`.

This `typescript@next` dependency made it into my lock file, and `importNpmLock` did not modify it during the link conversion. I fixed this by adding the following override in my `package.json`:

```json
  "overrides": {
    "downlevel-dts": {
      "typescript": "6.0.0-dev.20250812"
    }
  },
```

This fixes the problem for my package, but isn't ideal since it pins the `next` version to a specific version here. Any other dependencies that use a special version that `importNpmLock` doesn't understand may have the same issue.

To find this I had to override the `npmConfigHook` to use a custom local script so I can add extra logging:

```nix
npmConfigHook = pkgs.makeSetupHook {
  name = "npm-config-hook";
  substitutions = {
    nodeSrc = pkgs.srcOnly pkgs.nodejs;
    nodeGyp = "${pkgs.nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
    canonicalizeSymlinksScript = "${pkgs.importNpmLock}/canonicalize-symlinks.js";
    storePrefix = builtins.storeDir;
  };
} ./npm-config-hook-2.sh;
```

I copied the upstream script from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh) and added the `--verbose` flag to the `npm install` command, and then a `cat` for the corresponding log file which finally showed me the problem. There is likely some room for improvement around the log messages here to show the root cause without the overrides.
