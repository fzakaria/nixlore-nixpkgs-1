From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build popcorntime from source
Date: Sun, 30 Jun 2024 21:04:40 +0000
Message-ID: <323665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

popcorntime is already packaged in nixpkgs but I would like to test a patch I am writing for it (adding "momento" reader support https://github.com/popcorn-official/popcorn-desktop/issues/3020) and so I wonder what the reasion is for not packaging it from source ? 
Is it because the official archive contains things like a chrome runtime that is difficult to package otherwise ?


I tried to use mkYarn but I have never used yarn https://github.com/teto/home/blob/boot-fixes/pkgs/by-name/po/popcorntime-teto/package.nix.
```
$ nix build .#popcorntime-teto
note: keeping build directory '/tmp/nix-build-Popcorn-Time-modules-0.5.1.drv-2'
error: builder for '/nix/store/mi021r5fys08mah9280jizawf9blias1-Popcorn-Time-modules-0.5.1.drv' failed with exit code 1;
       last 13 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/pqlv06hphpsj491y45bd0w3m7dlnq3zg-offline".
       > Done in 0.02s.
       > yarn install v1.22.22
       > [1/4] Resolving packages...
       > [2/4] Fetching packages...
       > [] 0/1165[] 2/1165[] 9/1165[] 15/1165[] 17/1165[] 19/1165[] 24/1165[] 32/1165[] 42/1165[] 50/1165[] 58/1165[] 65/1165[] 68/1165[] 76/1165[] 88/1165[] 100/1165[] 110/1165[] 120/1165[] 133/1165[] 148/1165[] 163/1165[] 179/1165[] 197/1165[] 215/1165[] 233/1165[] 247/1165[] 264/1165[] 281/1165[] 299/1165[] 314/1165error Error: EACCES: permission denied, unlink '/nix/store/pqlv06hphpsj491y45bd0w3m7dlnq3zg-offline/node-temp.git'
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       > 
       For full logs, run 'nix log /nix/store/mi021r5fys08mah9280jizawf9blias1-Popcorn-Time-modules-0.5.1.drv'.
```
Regardless of nixpkgs, I wonder if there is any derivation lingering or any advice to do that ?
 
cc maintainer  @onny 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323665
