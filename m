From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: remove package
Date: Sat, 20 Apr 2024 21:16:19 +0000
Message-ID: <305484.c2067783105@nixpkgs.nixlore.dev>
In-Reply-To: <305484@nixpkgs.nixlore.dev>
References: <305484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067783105
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it may be better to add a `useGiCrystal` argument to `crystal.buildCrystalPackage`, and enabling that argument will
> 
> * toggle on `copyShardDeps` by default,
> * add `gobject-introspection` to `nativeBuildInputs`, and
> * add the following to build phase:
> 
> ```shell
> mkdir bin
> cd lib/gi-crystal
> shards build -Dpreview_mt --release --no-debug
> cd ../..
> cp lib/gi-crystal/bin/gi-crystal bin
> ```
> 
> This may reduce some common codes. The only thing that needs to be patched is then removing `shards install` commands in the Makefile.

These are good thoughts and I like it. But I think there's something wrong with the crystal on the Nix.
You know, like... we need to set the `shards.nix` file, then set `copyShardDeps = true`, then set `useGiCrystal = true;`, and then add a couple of patches, because nothing works with Crystal on nix.

While the "I use Arch btw" guys just do `shards install && shards build` and push their package to the AUR, we need...
1) Download Collision, try to package...
2) Realize that something is wrong, because it just won’t work
3) Take a couple of days to understand why
4) Got it! Take a couple of days to figure out how to fix this...
5) gi-crystal package with some patches!
6) Understand that this is a bad idea because every package that depends on it must have its own gi
-crystal because the version must match the version in shard.yml.
7) Take a couple of days to figure out how to fix this...
8) Make a PR to the main buildCrystalPackage function
9) Wait a couple of months until someone checks and merges the PR
10) FINALLY the collision package is correct, but you have to add this shit:
``` bash
mkdir bin
cd lib/gi-crystal
building shards -Dpreview_mt --release --no-debug
cd ../..
cp lib/gi-crystal/bin/gi-crystal bin
```
because you still can't run `shards install` and you need to build it manually :)))))))

I've spent so much time trying to package crystal applications because we have over-engineering for... over-engineering!

While the Arch Linux guys have a human environment on their system, we create a declarative shards.nix file on top of the declarative shard.yml and shard.lock LOCK FILE. We have a lock file, why do we need another lock????

I feel like a gun without bullets. I have the dependencies, but I can't use them because gi-crystal can't run from /nix/store, and blake3.cr doesn't build because Crystal2nix doesn't run scripts after installation.

While people use the default human-like environment, we can't use `shards install` because it is less reproducible than nix.

You know, it gets really crazy when we talk about reproducibility. We store deps into /nix/store, but we need the `copyShardDeps` flag to restore the normal project structure, because without it it doesn't work. Why do we use this shit if we still need to restore the project structure and copy it? Why don't we just use `shards install` during the download phase????

Because we don't like non-reproducible builds. But do we love so many hacks and patches? Do we really need all this over-engineering? It's not normal for you to need so much time just to run a program.

Going back to the `useGiCrystal` flag, I think it's better to create another builder called `buildGiCrystalApplication` or something like that.
Like python with `buildPythonPackage` and `buildPythonApplication`.
Add a `preBuild` hook to create and run gi-crystal.

But I have to do so much work for this, so... I don't know, it would be great if we just run `shards install`...
