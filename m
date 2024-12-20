From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sunshine: resolve tray icon issues
Date: Fri, 20 Dec 2024 01:38:10 +0000
Message-ID: <364438.c2556090416@nixpkgs.nixlore.dev>
In-Reply-To: <364438@nixpkgs.nixlore.dev>
References: <364438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364438#issuecomment-2556090416
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks in staging / staging-next as boost-185 is removed.

https://github.com/NixOS/nixpkgs/actions/runs/12423664740/job/34687593476

>        error: undefined variable 'boost185'
>        at /nix/store/z8w9nr9lsis5c8ayr1dc81cyg2r2qx2q-source/pkgs/top-level/all-packages.nix:18715:13:
>         18714|   sunshine = callPackage ../by-name/su/sunshine/package.nix {
>         18715|     boost = boost185;
>              |             ^
>         18716|   };

this will need to be moved to boost186 or some other boost version or reverted
