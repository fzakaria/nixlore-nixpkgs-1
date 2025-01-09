From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-01-06
Date: Thu, 09 Jan 2025 21:54:16 +0000
Message-ID: <371501.c2581315851@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2581315851
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build -f pkgs/top-level/release.nix release-checks` still broken in a weird way
> [hydra.nixos.org/build/284315748/nixlog/1/tail](https://hydra.nixos.org/build/284315748/nixlog/1/tail)


https://github.com/NixOS/nixpkgs/blob/594dd76c494e2ea49e3bd7c9e7486a2db365a48b/pkgs/top-level/nixpkgs-basic-release-checks.nix#L83

Possibly this:

 https://github.com/NixOS/nixpkgs/blob/594dd76c494e2ea49e3bd7c9e7486a2db365a48b/pkgs/by-name/ni/nixos-build-vms/build-vms.nix#L16

~~**Edit:** Never mind, that has already been present for a while.~~

**Edit 2:** I was looking at master, there has been a change in staging: https://github.com/NixOS/nixpkgs/commit/4ce241c88276a0892cc0907e805f2142b1f2b478#diff-90f79cbe31797b7c0340c1ce9d203cdb0997ae27eb133022ea1f10dc3f244eb2

**Edit 3:** `nix derivation show $(nix-instantiate -A nixos-build-vms)` reveals
```json
"buildPhase": "runHook preBuild\n\ntarget=$out\nif test -n \"$dir\"; then\n    target=$out/$dir/$name\n    mkdir -p $out/$dir\nfi\n\nsubstitute \"$src\" \"$target\" --replace-fail @buildVms@ /home/jtojnar/Projects/nixpkgs/pkgs/by-name/ni/nixos-build-vms/build-vms.nix --replace-fail @runtimeShell@ /nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash\n\nif test -n \"$isExecutable\"; then\n    chmod +x $target\nfi\n\nrunHook postBuild\n",
```
