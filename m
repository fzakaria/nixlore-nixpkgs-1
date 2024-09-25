From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.netcdf: 1.0.17 -> 1.0.18 & fixes
Date: Wed, 25 Sep 2024 15:14:13 +0000
Message-ID: <344457.c2374383578@nixpkgs.nixlore.dev>
In-Reply-To: <344457@nixpkgs.nixlore.dev>
References: <344457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344457#issuecomment-2374383578
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge this. Octave segfaults after running the unit tests for the netcdf Octave package.

You can use the following to reproduce this:
```sh
nix-shell -I "nixpkgs=$(pwd)" -p glibcLocales "octave.withPackages (os: with os; [ netcdf ])" \
          --command "octave-cli --eval 'pkg test netcdf'"
```
