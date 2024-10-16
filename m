From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 18:32:56 +0000
Message-ID: <348149.rc1803612954@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1802130242@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1802130242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803612954
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-ZFksGwKlXkz6XTs2QdalGB0hR16HfB69XQOFWI9X/KY=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.CYPRESS_INSTALL_BINARY = "0";
> +
> +  patches = [

unfortunately this does not work.
- contrary to what the documentation suggests, the scripts are still run, their exit code it just ignored
```
zap-chip> 🚀 Executing: npx tsc --build ./tsconfig.json
zap-chip> 🚀 Executing: npx copyfiles ./src-electron/**/*.sql ./src-electron/icons/* ./dist/
zap-chip> ⇝ npm error code ENOTCACHED
zap-chip> ⇝ npm error request to https://registry.npmjs.org/copyfiles failed: cache mode is 'only-if-cached' but no cached response is available.
zap-chip> ⇝ npm error Log files were not written due to an error writing to the directory: /nix/store/p7mkbjasx7cxrdxw9bl32p5fzxizdw6g-zap-chip-2024.09.27-npm-deps/_logs
zap-chip> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
zap-chip> 👎 Program npx exited with error code: 1
zap-chip> 1
```
- and then the copied files are really missing at runtime:
```
N /nix/store/y1g0f5z8h0b98wgxa9ayjdlvf25sycx9-zap-chip-2024.09.27/bin/zap   
{"level":50,"time":"2024-10-16T18:29:50.791Z","pid":22934,"hostname":"uqbar","name":"zap","msg":"Could not retrieve version from .version.json"}
🔧 Using state directory: /home/symphorien/.zap
Error: ENOENT: no such file or directory, open '/nix/store/y1g0f5z8h0b98wgxa9ayjdlvf25sycx9-zap-chip-2024.09.27/lib/node_modules/zap/dist/src-electron/db/zap-schema.sql'
    at open (node:internal/fs/promises:639:25)
    at Object.readFile (node:internal/fs/promises:1242:14)
    at loadSchema (/nix/store/y1g0f5z8h0b98wgxa9ayjdlvf25sycx9-zap-chip-2024.09.27/lib/node_modules/zap/dist/src-electron/db/db-api.js:522:29)
    at startNormal (/nix/store/y1g0f5z8h0b98wgxa9ayjdlvf25sycx9-zap-chip-2024.09.27/lib/node_modules/zap/dist/src-electron/main-process/startup.js:55:14)
    at Object.startUpMainInstance (/nix/store/y1g0f5z8h0b98wgxa9ayjdlvf25sycx9-zap-chip-2024.09.27/lib/node_modules/zap/dist/src-electron/main-process/startup.js:779:20)
```
