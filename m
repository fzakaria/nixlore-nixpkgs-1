From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Tue, 20 Feb 2024 06:59:32 +0000
Message-ID: <285362.c1953592961@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1953592961
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance of `grafana` build master vs. https://github.com/NixOS/nixpkgs/pull/284568:

master:
```
nix log /nix/store/h7aac712pcpx4481k0xfxklj6yd9k2kq-grafana-10.3.3.drv | grep completed
configurePhase completed in 1 minutes 27 seconds
buildPhase completed in 5 minutes 54 seconds
checkPhase completed in 18 minutes 25 seconds
```

on https://github.com/NixOS/nixpkgs/pull/284568:
```
nix log /nix/store/avnyk3vs3ig5mxc3hkj12r3xqfbcq37x-grafana-10.3.1 | grep completed
configurePhase completed in 1 minutes 26 seconds
buildPhase completed in 3 minutes 2 seconds
checkPhase completed in 11 minutes 57 seconds
```
But the package could also use some refactoring and cleanup. Especially, I would recommended to set `subPackages` to only build what is necessary (I'll add that to the docs as soon as I find the time).
