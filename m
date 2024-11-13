From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Wed, 13 Nov 2024 00:44:46 +0000
Message-ID: <349360.c2472038810@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2472038810
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gathered some data:

What makes this a bit inaccurate is that I assume that, if it uses `outputHashes`, then the lockfile can be removed from tree. This is not always the case: it still might be that upstream doesn't have a lockfile committed. (Though I believe there's only about 10 of these)

```
$ find -name "Cargo.lock" | wc -l
365
$ find -name "Cargo.lock" | xargs cat | wc -l
1248710

$ find $(rg outputHashes -l | xargs dirname) -name "Cargo.lock" | wc -l
294
$ find $(rg outputHashes -l | xargs dirname) -name "Cargo.lock" | xargs cat | wc -l
1139579
```
so around 90% of the total lines is from lockfiles that contain git deps.

(also, ~1million negative line diff would pretty crazy to do)

```
$ du pkgs/ -hd0
392M

$ find $(rg outputHashes -l | xargs dirname) -name "Cargo.lock" -delete

$ du pkgs/ -hd0
365M
```
meaning that these removable lockfiles took up around 7% of the space in the `pkgs` directory.

Looking at the tarball sizes before and after deletion:
`44.9M -> 38.3M`
