From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-check-updates: 16.14.12 -> 17.1.11
Date: Sun, 06 Oct 2024 14:42:16 +0000
Message-ID: <346891.c2395465015@nixpkgs.nixlore.dev>
In-Reply-To: <346891@nixpkgs.nixlore.dev>
References: <346891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346891#issuecomment-2395465015
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building npm-check-updates-17.1.3 (installPhase)
error: builder for '/nix/store/07bafpnazwhhiprnfl10csghaf17970b-npm-check-updates-17.1.3.drv' failed with exit code 1;
       last 25 log lines:
       > build/index-CWktU8PK.js  124.78 kB │ map:   423.93 kB
       > build/index.js           955.88 kB │ map: 3,420.30 kB
       > [vite:dts] Start rollup declaration files...
       > Analysis will use the bundled TypeScript version 5.4.2
       > *** The target project appears to use TypeScript 5.5.4 which is newer than the bundled compiler engine; consider upgrading API Extractor.
       > Analysis will use the bundled TypeScript version 5.4.2
       > *** The target project appears to use TypeScript 5.5.4 which is newer than the bundled compiler engine; consider upgrading API Extractor.
       > [vite:dts] Declaration files built in 2547ms.
       > 
       > ✓ built in 6.30s
       > Finished npmBuildHook
       > Running phase: installPhase
       > Executing npmInstallHook
       > npm error code 127
       > npm error path /build/source
       > npm error command failed
       > npm error command sh -c src/scripts/install-hooks
       > npm error sh: line 1: src/scripts/install-hooks: cannot execute: required file not found
       > npm error A complete log of this run can be found in: /build/.npm/_logs/2024-10-06T14_34_33_406Z-debug-0.log
       > jq: error (at <stdin>:7): Cannot index object with number
       >
       > up to date, audited 1 package in 1s
       >
       > found 0 vulnerabilities
       > cp: cannot create directory '/nix/store/7x5032xnqf7zk8bg7nys6pic0q6xv1mw-npm-check-updates-17.1.3/lib/node_modules/npm-check-updates/node_modules': No such file or directory
       For full logs, run 'nix log /nix/store/07bafpnazwhhiprnfl10csghaf17970b-npm-check-updates-17.1.3.drv'.
```
It seems that `npm pack` is running the [`prepare`](https://github.com/raineorshine/npm-check-updates/blob/3c347ac289141c7f51b70e525f570856aae3dada/package.json#L33) script although the `--ignore-scripts` flag is set

edit: it skips the `prepack` and `postpack` scripts, not the `prepare`
