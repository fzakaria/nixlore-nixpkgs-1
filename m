From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia open driver: build fails, missing pkg-config
Date: Mon, 03 Feb 2025 00:11:58 +0000
Message-ID: <378971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378971
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to compile the latest (570.86.16) nvidia open driver and getting the error `./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found`, but on log see
```
/nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
```
I think that the problem is in https://github.com/NixOS/nixpkgs/blob/d09f05e829f92aa480ede50128957c4670521762/pkgs/os-specific/linux/nvidia-x11/persistenced.nix#L22
Searching over issues and PR I checked that are a PR with this fixed and merged, but on master dont see it?
https://github.com/NixOS/nixpkgs/pull/100991
Why `pkg-config` was removed from the dependencies?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378971
