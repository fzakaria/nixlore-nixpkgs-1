From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Thu, 07 Nov 2024 22:35:48 +0000
Message-ID: <354083.c2463363506@nixpkgs.nixlore.dev>
In-Reply-To: <354083@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#issuecomment-2463363506
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed on build, I ran it a second time and it worked.  
Not familiar with node to know why.

```
Installing dependencies
/nix/store/d7006iafqr1x3xi5saa2l5avpf156cin-npm-config-hook/nix-support/setup-hook: line 3:    98 Segmentation fault      (core dumped) npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

error: builder for '/nix/store/igc7f3vm638g54x1ij3v6xslqf85v5rq-immich-1.120.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/4ybm2gg8xsdims9dxkisiakniakpb4cj-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9dv50h6mxgn38pnzrc8bfpvs85g719xy-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ick4hn783rmm8dch1r4q1sxdkh710rg-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jazbsxpyg9125cf1yn2ahiqh99nr7s4w-nixos-system-nixserver0-24.11.git.1df8bd30472f.drv' failed to build
```
