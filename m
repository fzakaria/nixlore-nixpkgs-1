From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Tue, 20 Feb 2024 00:01:16 +0000
Message-ID: <273556.c1953292984@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-1953292984
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've been using this derivation and it's worked pretty great. However I tried updating the versions and hashes, and now I'm getting this error. I think it means there is an issue with the package-lock.json, but I'm not sure. Any idea how I can work around it? 

```
npm ERR! code 1
npm ERR! path /build/source/node_modules/esbuild
npm ERR! command failed
npm ERR! command sh -c node install.js
npm ERR! [esbuild] Failed to find package "@esbuild/linux-x64" on the file system
npm ERR!
npm ERR! This can happen if you use the "--no-optional" flag. The "optionalDependencies"
npm ERR! package.json feature is used by esbuild to install the correct binary executable
npm ERR! for your current platform. This install script will now attempt to work around
npm ERR! this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
npm ERR!
npm ERR! [esbuild] Trying to install package "@esbuild/linux-x64" using npm
npm ERR! [esbuild] Failed to install package "@esbuild/linux-x64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/linux-x64@0.18.20
npm ERR! npm ERR! code ENOTCACHED
npm ERR! npm ERR! request to https://registry.npmjs.org/@esbuild%2flinux-x64 failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR!
npm ERR! npm ERR! Log files were not written due to an error writing to the directory: /nix/store/1vijb0vqh4b0xkr1810cx9w3q39nvnvx-open-webui-0.0.1-npm-deps/_logs
npm ERR! npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
npm ERR!
npm ERR! [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.18.20.tgz"
npm ERR! [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.18.20.tgz": getaddrinfo EAI_AGAIN registry.npmjs.org
npm ERR! /build/source/node_modules/esbuild/install.js:275
npm ERR!         throw new Error(`Failed to install package "${pkg}"`);
npm ERR!               ^
npm ERR!
npm ERR! Error: Failed to install package "@esbuild/linux-x64"
npm ERR!     at checkAndPreparePackage (/build/source/node_modules/esbuild/install.js:275:15)
npm ERR!     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
npm ERR!
npm ERR! Node.js v20.11.1

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/1vijb0vqh4b0xkr1810cx9w3q39nvnvx-open-webui-0.0.1-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```

EDIT: It's an issue with their package-lock.json. I applied a patch to the package.json and package-lock.json including the missing dependency and it works. However it seems they've added a backend component and this static deploy doesn't work anymore.
