From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: mkPackage: init
Date: Mon, 20 Jan 2025 00:07:22 +0000
Message-ID: <371613.c2601084523@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613#issuecomment-2601084523
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The multi-layer overriding stuff was just a POC (and a programming exercise).
I was thinking I should remove it. It becomes really confusing once multiple layers begin being overridden destructively (e.g. overriding `buildInputs` in a way that does not append to `prev.buildInputs`). Also, it's not obvious whether a layer should use the final layer's fix-point or its own (I'd say only use the final layer).

I still haven't looked thouroughly through your own PR, but having layer-specific attrs under different parts of the attrset looked promising.

> you now override package inputs through .overrideAttrs instead of .override
>   this means you don't need to worry about callPackage pulling in unwanted stuff that has a name clash with your input anymore

Let me elaborate
Currently, creating the `.override` interface for a package consists of putting the configurable values into the decunstructed function args, e.g: `{ ..., foo, fooSupport ? false  }: ...` and letting `callPackage` make it overridable.
In this case, `callPackage` only populates the `foo` value with `pkgs.foo`, but since there is no `pkgs.fooSupport` `fooSupport` just gets the default `false` value.
However if you used some very common name instead of `fooSupport`, e.g. `src` (maybe this package is some generic package, idk), it will get populated with `pkgs.src` (there's a package named `src`) even if there was a default value set with `?` for `src`, e.g.: `{ src ? hello.src }`.

I really disliked this, so I just used `import` instead of `callPackage`, and now there's no `.override` anymore (by default).
