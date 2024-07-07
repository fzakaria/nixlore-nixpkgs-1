From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Function for transforming store path contents
Date: Sun, 07 Jul 2024 01:18:41 +0000
Message-ID: <264541.c2212143605@nixpkgs.nixlore.dev>
In-Reply-To: <264541@nixpkgs.nixlore.dev>
References: <264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264541#issuecomment-2212143605
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal: `lib.fileset.serializable`, a smaller dialect that can be executed by derivations

The crucial limitation of derivations is that we can't serialize Nix functions into it,¹ so I think it makes sense to name it after this property.

This sublibrary would consist primarily of lazy, mostly dumb constructors, that construct a data structure without performing any computation.
The only behavior that occurs in `union`, `intersect`, etc, is the automatic conversion from path values to filesets.
`pathExists` is not called.

After constructing the serializable fileset, the only two operations to consume it are
 - a conversion function to regular filesets
 - `lib.fileset.serializable.toJSON { root, fileset }`

`toJSON` maps over all the path values stored in `fileset` to compute relative paths from `root` to each path. This operation produces an equivalent data structure, except the location in path value space is lost; exactly what we need.

Example output

```json
{ "unions": [
  { "path": "./src/foo.cc" },
  { "byExt": {
    "root": { "path": "./include" },
    "ext": ".hh"
  }}
]}
```

Note that we can't have a `filter` function, so we'll need special purpose combinators.

In Nixpkgs we'll implement a program that can perform a filtering copy using the JSON as its input, and a simple runCommand-flavored derivation helper.

Details
- Maybe this should be `pkgs.filesets` instead of `lib.filesets.serializable`?
- Maybe `byExt` is too specific. Make the interface itself more powerful with e.g. regex matching? `byExt` could be implemented in pure Nix by translating its specific behavior to a regex. 
- The source filtering derivation really wants to be a derivation with content addressed output, so that it benefits from early cutoff. When a change anywhere in the fileset root happens, all source filters must rerun, but most of them produce the same output. Making that output content-addressed means that it is as effective at prevent rebuilds as evaluation-time fileset evaluation. (Not counting the cheap filtering drvs of course)

Resolving path values works well
- https://github.com/NixOS/nix/pull/11055 uses it, but only for the `root` parameter, ignoring the actual fileset. This proposal would allow the fileset to be serialized too.
  - basically cardboard mvp that is actually already useful; just not hermetic and doesn't prevent rebuilds, but is interface compatible:
    > ```nix
    > root = ./.;
    > src = fetchFromGitHub foo;
    > resolveRelPath = p: lib.path.removePrefix root p;
    > resolvePath = p: src + "/${resolveRelPath p}";
    > filesetToSource = { root, fileset }: resolvePath root;
    > # arrange package.nix files to accept filesetToSource as argument
    > # it makes them vendorable into Nixpkgs despite their fileset
    >```

¹ It's not _fundamentally_ impossible, but very complex to implement, and very likely to make your drv hashes inadvertently depend on evaluator implementation details.
