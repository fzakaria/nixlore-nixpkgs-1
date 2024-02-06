From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 06 Feb 2024 14:20:55 +0000
Message-ID: <286518.rc1479902326@nixpkgs.nixlore.dev>
In-Reply-To: <286518.patch.128fde0acec2@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.patch.128fde0acec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1479902326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1070,30 +1070,29 @@ rec {
>      else concatMapStringsSep "." escapeNixIdentifier path;
>  
>  
> -  /* Get a package output.
> +  /* Get the output derivation with specific name of a package.

Oh, and output derivation is not a thing either. Closest is probably a “derivation output” but that is not a special thing.  Really, you get the same store derivation either way – see the following pure Nix expressions (no Nixpkgs):

```nix
nix-repl> foo = (derivation { name = "foo"; outputs = ["out" "dummy"]; builder = "something"; system = builtins.currentSystem; })

nix-repl> foo
«derivation /nix/store/9h8ldpf7qihnk4fyzj6jfbl4gpsr3k9i-foo.drv»

nix-repl> foo.out
«derivation /nix/store/9h8ldpf7qihnk4fyzj6jfbl4gpsr3k9i-foo.drv»

nix-repl> foo.dummy
«derivation /nix/store/9h8ldpf7qihnk4fyzj6jfbl4gpsr3k9i-foo.drv»
```

The store derivation contains all outputs:

```ShellSession
$ nix derivation show /nix/store/9h8ldpf7qihnk4fyzj6jfbl4gpsr3k9i-foo.drv
{
  "/nix/store/9h8ldpf7qihnk4fyzj6jfbl4gpsr3k9i-foo.drv": {
    "args": [],
    "builder": "something",
    "env": {
      "builder": "something",
      "dummy": "/nix/store/ssv0b9s9w3zw4br6zhghww6smiw2ghjh-foo-dummy",
      "name": "foo",
      "out": "/nix/store/fsmr038gnky9bv7z5byyss2hf6iha2q7-foo",
      "outputs": "out dummy",
      "system": "x86_64-linux"
    },
    "inputDrvs": {},
    "inputSrcs": [],
    "name": "foo",
    "outputs": {
      "dummy": {
        "path": "/nix/store/ssv0b9s9w3zw4br6zhghww6smiw2ghjh-foo-dummy"
      },
      "out": {
        "path": "/nix/store/fsmr038gnky9bv7z5byyss2hf6iha2q7-foo"
      }
    },
    "system": "x86_64-linux"
  }
}
```

In Nix, the [`derivation`](https://nixos.org/manual/nix/stable/language/derivations) function will actually (in addition to producing a store derivation) return an attribute set. And it will add some extra attributes that make it special:

```nix
nix-repl> builtins.attrNames foo
[ "all" "builder" "drvAttrs" "drvPath" "dummy" "name" "out" "outPath" "outputName" "outputs" "system" "type" ]

nix-repl> {type = "derivation";}
«derivation ???»
```

Notably, the `derivation` function adds `outPath` attribute, which determines how an attribute set is turned into string:

```nix
nix-repl> foo.outPath
"/nix/store/fsmr038gnky9bv7z5byyss2hf6iha2q7-foo"
```

And also one attribute per output, that will contain a similar attribute set with `outPath` and `outputName` attributes changed:

```nix
nix-repl> foo == foo.out
true

nix-repl> foo.dummy.outPath
"/nix/store/ssv0b9s9w3zw4br6zhghww6smiw2ghjh-foo-dummy"

nix-repl> foo.dummy.outputName
"dummy"
```
