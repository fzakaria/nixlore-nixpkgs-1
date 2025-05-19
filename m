From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 19 May 2025 16:23:28 +0000
Message-ID: <406531.c2891605191@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2891605191
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagged for backport, the PR should only contain backwards-compatible changes: we reproduce the original public interface (essentially, top-level derivations exposed by `cudaPackages`, and most of `cudaPackages.flags` - although we're yet to define the subset precisely) using slightly different internals. The intent is we'll have exposed the experimental out-of-tree customization support in the release branch (opt-in and no liability), and ensure smoother backporting of any potential future PRs.

My current assessment is

1. we can rename the top-level fixpoint from `cudaLib` to something like `_cudaInternals`,
2. we may backport "breaking" changes to `_cudaInternals` (only `cudaPackages` is public)
3. we keep the static/seed data in `_cudaInternals`,
4. we instantiate the "db" (https://github.com/NixOS/nixpkgs/pull/406740) inside "internals", passing it the seed data,
5. (layering/arrow directions) we assume the convention that
   1. the "seed data" inside the fixpoint must not have any dependencies,
   2. the "db" may only depends on "seed data",
   3. a cuda package set may depend on the db but may not "own" (instantiate) a db,
   4. a cuda package set may depend on a "package set configuration", which
      0. requests host and target platforms,
      1. requests capabilities,
      2. maps "pname" to an optional "version"
      3. maps "compatibility tag names" to optional "compatibility tags" (e.g. "cuda" to "cuda12")
   5. `cudaLib` part of `_cudaInternals` may include a function generating a "cuda package set configuration" from
     1. the db
     2. `config`
     3. `{host,target}Platform`
     4. a structure mapping "product name" (e.g. "cuda", "cudnn") to "product release" ("product version"; e.g. `"cuda" => "12.8", "cudnn" => "8.9"`); the pair ("product name", "product version") must be registered in the db; the mapping of `pname` to `version` is completed with `null`s if necessary

@ConnorBaker idk how is your availability this week, if needed and if you're OK with the proposed scheme, I can apply necessary changes to your branch.

Suggestions, objections?
