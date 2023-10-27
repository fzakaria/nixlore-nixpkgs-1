From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Fri, 27 Oct 2023 22:20:04 +0000
Message-ID: <263575.c1783570678@nixpkgs.nixlore.dev>
In-Reply-To: <263575@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#issuecomment-1783570678
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did as suggested, but the results is not pretty to read in source. Perhaps a CI check that looks for dead links is the way to go?

EDIT: humble beginnings:

```
$ pandoc pkgs/README.md --from gfm --to html | htmlq a --attribute href | grep -E '\.md(#[a-z]+)?'
../CONTRIBUTING.md
./by-name/README.md
./by-name/README.md
./by-name/README.md
../CONTRIBUTING.md#commit-conventions
../CONTRIBUTING.md#file-naming
../CONTRIBUTING.md#commit-conventions
../CONTRIBUTING.md#how-to-backport-pull-requests
../CONTRIBUTING.md#how-to-backport-pull-requests
```
