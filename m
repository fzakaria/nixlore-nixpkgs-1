From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Mon, 04 Dec 2023 23:49:31 +0000
Message-ID: <271797.rc1414667215@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414667215
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

I think the explanation could be improved a bit, in particular we only need two derivations for a demo:
```nix
with import <nixpkgs> {};
let
  bar = stdenv.mkDerivation {
    name = "bar";
    dontUnpack = true;
    propagatedBuildInputs = [ hello ];
    postInstall = "mkdir $out";
  };
in
stdenv.mkDerivation {
  name = "foo";
  dontUnpack = true;
  buildInputs = [ bar ];
  postInstall = "hello > $out";
}
```
Along with an explanation like
> Because `hello` is in the `propagatedBuildInputs` of `bar`, any derivation with `bar` in its `buildInputs` will also get `hello` as a propagated `buildInputs`. In this case this allows `foo` to call `hello` without declaring it directly in `buildInputs`

Maybe this could be its own small section, along with a graph that mirrors these derivation names.
