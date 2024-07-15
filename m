From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Mon, 15 Jul 2024 15:27:01 +0000
Message-ID: <327063.c2228776375@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2228776375
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a similar analysis of `Cargo.lock` file out of curiosity a few weeks ago.
But I focused more on git repository itself, rather than tarballs.

```sh
git rev-list --objects --filter=object:type=blob origin/master | git cat-file --batch-check='%(objectsize:disk) %(rest)' | awk '{n=split($2,a,"/"); arr[a[n]]+=$1} END {for (i in arr) print arr[i], i}' | sort --numeric-sort --reverse | numfmt --to=iec-i --suffix=B --padding=7 --round=nearest | head -n 50
```

Turns out that `Cargo.lock` is far from being the worst offender with regard to git repository size. With `hackage-packages.nix` being the worst.
```
 787MiB hackage-packages.nix
 477MiB all-packages.nix
 222MiB default.nix
 164MiB python-packages.nix
  92MiB node-packages.nix
  60MiB perl-packages.nix
  35MiB maintainer-list.nix
  31MiB generated.nix
  31MiB melpa-generated.nix
  26MiB cran-packages.nix
  22MiB recipes-archive-melpa.json
  18MiB Cargo.lock
  12MiB melpa-stable-generated.nix
  11MiB yarn.lock
```

Though I do agree that with regard to tarballs, it's a different story.
