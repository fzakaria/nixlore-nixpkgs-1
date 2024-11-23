From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Sat, 23 Nov 2024 06:33:54 +0000
Message-ID: <355053.rc1855133116@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1854703397@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1854703397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1855133116
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json
> @@ -0,0 +1,16 @@
> +{

> Unfortunately, I think I was correct here:
> 
> > Or can packages on npm reference other platforms and Yarn just can’t support fetching them?
> 
> The npm docs imply that the fields are quite freeform; e.g. the [`cpu` example](https://docs.npmjs.com/cli/v10/configuring-npm/package-json#cpu) uses `mips` as an example. That means that this is just a limitation of Yarn’s configuration format rather than a constraint on the actual packages in existence, and there are packages that could change in the future if we add new platforms like RISC‐V.
> 

Actually, it is not a limitation of the configuration, as it can be adapted to include everything node supports. https://yarnpkg.com/configuration/yarnrc#supportedArchitectures says:

>List of CPU architectures to cover.
See https://nodejs.org/docs/latest/api/process.html#processarch for the architectures supported by Node.js

which states:
>The operating system CPU architecture for which the Node.js binary was compiled. Possible values are: 'arm', 'arm64', 'ia32', 'loong64', 'mips', 'mipsel', 'ppc', 'ppc64', 'riscv64', 's390', 's390x', and 'x64'.

So we can include all of those for our `supported-archs`. Adding this, btw, didn't change the cache for pgadmin, either.
I looked into how `yarn-berry` does its comparisons (since these values are for the local `.yarnrc.toml` config file) and it compares it to upstreams `package.json` file. This file has the same fields (https://yarnpkg.com/configuration/manifest#cpu) and, more importantly, _only_ the `libc` and `os` fields we already have.

> The correct solution here would be to fetch everything independent of platform – theoretically Yarn could add `all` values here to opt in to fetching everything, but writing our own deterministic fetcher would make it easy and also obviate the other reproducibility concerns. 

Yes, writing our own fetcher could be a solution. This will be quite a task to parse the `yarn.lock` file and generate the cache. I really feel uncomftable reinventing the wheel, though. We do have a package manager, which already parses this file and also controlls the specs about our architectures. I don't want to write yet another solution of `yarn2nix`

>If neither of those is an option, perhaps we can find a way to check that nothing in the dependency tree references any platform we haven’t included in this file, and otherwise bail out? 

There seems to be an option (`yarn info --all --manifest --json`) which prints all the manifests, but _not one_ had a `cpu`, `libc` or `os` field. There is another option (`yarn npm info _packageName_ --json`) which prints the upstream manifest and from the quick peek I took, didn't include any of those, either.

>If we can’t do even that, then it’d be good if someone could write a script to scan the npm repository and collect every value that is used in practice so that we can include them all from the start and reduce the scope of potential changes.
> Because we’re adding fundamental packaging infrastructure here that is part of our public interface and will surely be relied upon by out‐of‐tree packages, and changing FOD hashes are very difficult to spot and debug, I don’t think we’ll have the option of _just breaking it_ in the future, unless we can show that the backwards incompatibility would be entirely theoretical in the existing public corpus.

Totally agree. This is why we added versions here. Not only because upstream has two supported versions (3 and 4), but also because their `yarn.lock` files differ. 
If there is a situation where either the file format changes, or the supported architectures, I would suggest adding another version (e.g. `yarn-berry_5` or `yarn-berry_39`). This will keep all the hashes intakt, be reproducible and still be able to adapt to future changes.
