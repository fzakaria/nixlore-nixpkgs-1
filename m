From: "flintflump" <flintflump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Tue, 17 Sep 2024 08:22:59 +0000
Message-ID: <341867.c2354864709@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2354864709
X-GitHub-Login: flintflump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2353605065, it seems that the new logic for zfs' latestCompatibleLinuxKernel (introduced in https://github.com/NixOS/nixpkgs/commit/27b52adcb4c933be136b802af32765ca0dc4b75d) chooses a libre Kernel:

Working commit (f4c846a)
```console
nix-repl> pkgs.zfs_2_2.passthru.latestCompatibleLinuxPackages.kernel.isLibre
false

nix-repl> pkgs.zfs_2_2.passthru.latestCompatibleLinuxPackages.kernel.name
"linux-6.6.50"
```
Non-working commit (8f7492c):
```console
nix-repl> pkgs.zfs_2_2.passthru.latestCompatibleLinuxPackages.kernel.isLibre
true

nix-repl> pkgs.zfs_2_2.passthru.latestCompatibleLinuxPackages.kernel.name
"linux-6.10.10"
```

It seems https://github.com/NixOS/nixpkgs/commit/34e1748391b028788b14a30740309e1739293c77 might be the culprit.
