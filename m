From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request for Haskell packages: `mark-unbroken.sh` script
Date: Tue, 12 Mar 2024 02:38:24 +0000
Message-ID: <293115.c1989883475@nixpkgs.nixlore.dev>
In-Reply-To: <293115@nixpkgs.nixlore.dev>
References: <293115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293115#issuecomment-1989883475
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also be implemented, maybe less effort, some way like this:
- create a new temporary branch from `haskell-updates`
- delete all packages from `broken.yaml`; commit
- build all packages on Hydra, which identifies the broken ones
- run `mark-broken.sh`
- new `broken.yaml` committed to `haskell-updates`


tldr: simply delete everything in `broken.yaml`, test everything again,  and re-add the broken packages.
