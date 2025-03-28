From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Fri, 28 Mar 2025 22:58:01 +0000
Message-ID: <393108.c2762784996@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2762784996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Extremely concerning. Can you post the derivation hash and git hash you have?

I'm pretty sure you can reproduce it by running `nix-build -A immich.npmDeps --check`.
On 865b1d8a9d26 I get
```
$ nix-build -A immich.npmDeps
this derivation will be built:
  /nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv
building '/nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv' on 'ssh://nix@willard'...
copying 0 paths...
Running phase: unpackPhase
unpacking source archive /nix/store/84n3v1gmip4b0m09l25sdilwc8h9qrs4-source/server
source root is server
Running phase: patchPhase
ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
error: build of '/nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv' on 'ssh://nix@willard' failed: builder for '/nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/84n3v1gmip4b0m09l25sdilwc8h9qrs4-source/server
       > source root is server
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
       For full logs, run 'nix-store -l /nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv'.
error: builder for '/nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/84n3v1gmip4b0m09l25sdilwc8h9qrs4-source/server
       > source root is server
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
       For full logs, run 'nix-store -l /nix/store/qa60w5n5qnqsh40haj88lxjh02njsc1j-immich-1.130.2-npm-deps.drv'.
```
