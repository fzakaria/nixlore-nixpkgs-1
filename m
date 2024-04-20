From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: remove package
Date: Sat, 20 Apr 2024 18:15:55 +0000
Message-ID: <305484.c2067747412@nixpkgs.nixlore.dev>
In-Reply-To: <305484@nixpkgs.nixlore.dev>
References: <305484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067747412
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may be better to add a `useGiCrystal` argument to `crystal.buildCrystalPackage`, and enabling that argument will
- toggle on `copyShardDeps` by default,
- add `gobject-introspection` to `nativeBuildInputs`, and
- add the following to build phase:
```shell
mkdir bin
cd lib/gi-crystal
shards build -Dpreview_mt --release --no-debug
cd ../..
cp lib/gi-crystal/bin/gi-crystal bin
```
This may reduce some common codes. The only thing that needs to be patched is then removing `shards install` commands in the Makefile.
