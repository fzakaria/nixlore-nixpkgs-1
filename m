From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Sun, 26 Mar 2023 13:39:25 +0000
Message-ID: <295033.c1988793153@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793153
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I think y'all would absolutely be interested in a system I wrote that is literally this.

I had to serialize fetcher args for a node2nix style lib and have two implementations of a fetcher serializer with the nix builtins and several nixpkgs fetchers already covered.

Its abstracted so you can swap between builtins and Nixpkgs fetchers seamlessly.

It took a lot of effort to write all of them so using what I have as a foundation could save a lot of time.

One approach used modules and another is "from scratch" with regular nix expressions.

The only note I'll add is that for large JSON files you may have a performance loss compared to a Nix file because the evaluator cache does work on JSON.

Full URL parser, and abstractions for "flake refs": https://github.com/aakropotkin/rime#flake-ref-types

Wrappers for Nixpkgs and builtin fetchers ( uses previous repo, no modules ): https://github.com/aakropotkin/rime#flake-ref-types

Second approach using modules ( simple ): https://github.com/aakropotkin/floco/blob/main/modules/fetcher/interface.nix

Second approach using more complex modules that align with the Nix "inputs"/ `libfetchers` interface ( potentially useful but much more complicated, not my favorite ): https://github.com/aakropotkin/floco/blob/1464d0098e8e2b28851099df82edeb89dbb53745/lib/types.nix#L167


For the module system the "serialize" and "unserialize" routines handle relative paths correctly, and carry a string field that can be used to indicate which "backend" should be used.
For example the following forms are equivalent ( except for the `fetcher` arg ):
```nix
{
  a = {
    type = "tarball";
    url = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz";
    sha256 = "...";
  };
  
  b = {
    url = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz";
    hash = "...";
    unpack = true;  # optional because of `.tgz' suffix
  };
  
  c = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz?narHash=...";
  
  d = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz?sha256=...";
  
  e = {
    url = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz";
    fetcher = "nixpkgs#fetchZip";
    narHash = "...";
  };
  
  # `type = "tarball";' is inferred from `.tgz' suffix 
  f = {
    url = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz";
    fetcher = "builtins.fetchTree";
    narHash = "...";
  };
  
  g = {
    url = "https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz";
    fetcher = "builtins.fetchTarball";
    narHash = "...";
  };
  
  h = "builtins.fetchTarball:https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz?hash=...";
  
  # You can set a "preferred backed" for `tarball', default is `builtins.fetchTarball'
  i = "tarball+https://registry.npmjs.org/lodash/-/lodash-4.17.21.tgz?sha256=...";
}
```
  
Also this works:
```nix
{
  j = "path:./foo";
  k = {
    path = "./foo";
    # This works but probably not recommended for `nixpkgs' ( nifty though )
    # You can also use an string being the name of a declared filter.
    filter = "name: type: ( baseNameOf name ) != \".git\"";
  };
}
```
