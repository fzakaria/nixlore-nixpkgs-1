From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Wed, 09 Apr 2025 04:19:41 +0000
Message-ID: <394620.c2788238459@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2788238459
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Low-tech solution:

```sh
# check-reproducible.sh
set -ex

if test -e rebuild-1 || test -e rebuild-2; then
    echo "delete rebuild-1/ and rebuild-2/ first"
    exit 1
fi

drv=$(nix eval "$1" --apply "pkg: (pkg.overrideAttrs { __REBUILD = true; }).drvPath" --raw)
out=$(nix derivation show "$drv" | jq -r ".[].outputs.out.path")

# just in case it already exists
nix store delete "$out" --option keep-outputs false
nix build "$drv^*" --no-link
cp -r "$out" rebuild-1

nix store delete "$out" --option keep-outputs false
nix build "$drv^*" --no-link
cp -r "$out" rebuild-2

diff -r rebuild-1 rebuild-2
```
