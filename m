From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Wed, 25 Jun 2025 14:03:00 +0000
Message-ID: <419255.c3004900713@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3004900713
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my plan currently is to just build an `importLock` functionality, no custom fetcher using a hash.

And it works like this:

_NOTE: since there are 3 kinds of dependencies with deno (npm, jsr and direct url), there are usually 3 cases to consider_

1. parse the lockfile into a common format (preprocessing step)
   1. get a `deno.lock` file as an argument.
   2. there is a parser (written in nix) for the lockfile that
      a. reads the version of the lockfile
      b. chooses the appropriate converter for the version
      c. converts the packages information from the lockfile into our custom `common lockfile format`
   3. there is a npm lockfile converter that converts the npm section of the `common lockfile format` into a format that npm accepts
2. fetch deps (FOD step)
   1. there is a custom fetcher for jsr dependencies. it receives the `common lockfile format` as an argument and
      a. fetches the files (using nixpkgs fetchurl), where each file needs its own derivation, since that is what we have the hashes for
      b. the derivations are added to the lockfile attrset
   2. there is a custom fetcher for url dependencies. it receives the `common lockfile format` as an argument and
      a. fetches the files (using nixpkgs fetchurl), where each file needs its own derivation, since that is what we have the hashes for
      b. the derivations are added to the lockfile attrset
   3. the generated npm lock file is fed to the `fetchNpmDeps` fetcher and the resulting node_modules folder is our `common npm deps folder structure`
3. convert folder structure and metadata (postprocessing step)
   1. there are 3 converters, they run inside a mkDerication buildPhase
      a. there is a `common jsr deps folder structure` converter
      b. there is a `common url deps folder structure` converter
      c. there is a `common npm deps folder structure` converter
   2. they convert our common formats into the formats that the current deno version expects, they also creates any necessary meta data files etc.
      this could be more involved logic, using information from the lockfile, which might be difficult to do well in just shell script, so this should probably be done in some stronger language.

With preprocessing and postprocessing, the FOD's won't change often, if ever, since they are decoupled from any breaking changes that deno could introduce.
If the lockfile changes, then we write a new preprocessing converter.
If the folder strucuture changes, then we write a new postprocessing converter.

Still it's possible that something in step 2 will have to be changed, so
the version of that fetcher should be part of the name of the FODs.

---

I am unsure about wether 2.3. is a good idea, since it introduces a dependency on the `fetchNpmDeps` helper.

You said

> but for NPM maybe we could adapt the existing fetcher codebase so that there’s a lower layer that can take the relevant information for a single package directly rather than requiring it to be in package-lock.json format

But I'm not sold on that yet either.

---

There are multiple individual rust crates that contain the logic for the things we need to do

For deno.lock: https://crates.io/crates/deno_lockfile
For npm cache: https://crates.io/crates/deno_npm_installer https://crates.io/crates/deno_npm_cache

and some more.

From what I can tell they are not really doing what we need.

On paper it seems like a good idea to use them, but somehow they don't really fit into the architecture I lined out now.

---

Ideas? Objections?
