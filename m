From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Tue, 11 Feb 2025 12:37:20 +0000
Message-ID: <372605.c2650700527@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2650700527
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having the same issue:

```
read config.gypi ENOENT: no such file or directory, open '/nix/store/akcrla03vhw2hhdd6d5fwkbglincjvvy-nodejs-22.13.1-source/include/node/config.gypi'
```

By doing a quick look at `nodejs-source`, it does not have an include folder:

```shell
$ ls /nix/store/akcrla03vhw2hhdd6d5fwkbglincjvvy-nodejs-22.13.1-source/include
"/nix/store/akcrla03vhw2hhdd6d5fwkbglincjvvy-nodejs-22.13.1-source/include": No such file or directory (os error 2)
```

But `nodejs` does have the required file:

```
$ ls /nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/include/node/config.gypi
 /nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/include/node/config.gypi
```

I've managed to find a workaround by copying the impl of [`pkgs.npmHooks.npmConfigHook`] to change the value of `nodeSrc` from `srcOnly nodejs` to just `nodejs`:

```diff nix
  npmConfigHook = makeSetupHook {
    name = "npm-config-hook";
    substitutions = {
-     nodeSrc = srcOnly nodejs;
+     nodeSrc = nodejs;
      nodeGyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";


      # Specify `diff`, `jq`, and `prefetch-npm-deps` by abspath to ensure that the user's build
      # inputs do not cause us to find the wrong binaries.
      diff = "${pkgs.diffutils}/bin/diff";
      jq = "${pkgs.jq}/bin/jq";
      prefetchNpmDeps = "${pkgs.prefetch-npm-deps}/bin/prefetch-npm-deps";


      nodeVersion = nodejs.version;
      nodeVersionMajor = pkgs.lib.versions.major nodejs.version;
    };
  } ./npm-config-hook.sh;
```

[`pkgs.npmHooks.npmConfigHook`]: https://github.com/NixOS/nixpkgs/blob/a398fe3197a5413e8ce62fc30af7cef64936e8f1/pkgs/build-support/node/build-npm-package/hooks/default.nix#L16-L31
