From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] Electron updates
Date: Sun, 31 Dec 2023 20:34:57 +0000
Message-ID: <276896.c1873033783@nixpkgs.nixlore.dev>
In-Reply-To: <276896@nixpkgs.nixlore.dev>
References: <276896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276896#issuecomment-1873033783
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like electron 27 stopped building after this PR: https://hydra.nixos.org/job/nixos/release-23.11/nixpkgs.electron_27.x86_64-linux. Link to [the first failing build](https://hydra.nixos.org/build/245015684) -- hydra it says "timed out", but when I build it locally it fails quickly like this:

```
electron-unwrapped> applying patch /nix/store/cdzsrjbhi7h3dfis0jnb52kj1cva7qk2-b9bef8e9555645fc91fab705bec697214a39dbc1.patch
electron-unwrapped> patching file build/config/linux/atspi2/BUILD.gn
yarn config v1.22.19
success Set "yarn-offline-mirror" to "/nix/store/a7ms4pzsx7fi7z1izqjjq8ayg8lg0bcx-offline".
Done in 0.05s.
yarn install v1.22.19
[1/4] Resolving packages...
[2/4] Fetching packages...
error An unexpected error occurred: "EACCES: permission denied, unlink '/nix/store/a7ms4pzsx7fi7z1izqjjq8ayg8lg0bcx-offline/typescript___typescript_5.1.3.tgz'".
info If you think this is a bug, please open a bug report with the information provided in "/build/src/electron/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
electron-unwrapped> /nix/store/pjnx8s1m422bb32kwys0imzn3q92xs1i-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/spw1mcb112ahxn0n8q03p2qcxq53n4vx-electron-unwrapped-27.2.0.drv' failed with exit code 1;
```
