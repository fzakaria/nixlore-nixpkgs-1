From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib/textClosures
Date: Tue, 29 Oct 2024 16:34:56 +0000
Message-ID: <351872.rc1821180286@nixpkgs.nixlore.dev>
In-Reply-To: <351872.rc1821078504@nixpkgs.nixlore.dev>
References: <351872@nixpkgs.nixlore.dev> <351872.rc1821078504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351872#discussion_r1821180286
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -46,18 +46,29 @@ let
> [...]
> +
> +    :::{.note}
> +    The interface of this function is kind of messed up, since
> +    it's way too overloaded and almost but not quite computes a
> +    topological sort of the depstrings.
> +    :::
> +  */
>    textClosureList = predefined: arg:

Looking at them, they just seem like helpers, similar to how `lib.nameValuePair` is meant to be used with `lib.listToAttrs`. `textClosureMap` is probably to `lib.textClosureList` like `lib.concatMapStringsSep` is to `lib.concatStringsSep`. Not exactly, but in the sense that it's purpose is to be a shortand to map something before the `textClosureList` operation (and in this case concat with newlines as well).

We could reuse the helpers in the example to encourage their usage. I'm not sure if they are actually that useful though, might only be unnecessary overhead. What do you think about this?

```nix
textClosureList {
  a = fullDepEntry "a: depends on b, c and e" [ "b" "c" "e" ];
  b = noDepEntry "b: no dependencies";
  c = fullDepEntry "c: depends on b" [ "b" ];
  d = fullDepEntry "d: not being depended on by anything in `arg`" [ "c" ];
  e = fullDepEntry "e: depends on c, depended on by a, not in `arg`" [ "c" ];
} [
  "a"
  "b"
  "c"
]
=> [
  "b: no dependencies"
  "c: depends on b"
  "e: depends on c, depended on by a, not in `arg`"
  "a: depends on b, c and e"
]
```

As for `packEntry`, it doesn't seem to be used anywhere. I can't think of a good usecase for anonymous nodes at the moment ¯\\\_(ツ)\_/¯

`stringAfter` looks like it's used around the module system. Usage looks similar to how it's used in [the home-manager DAG system](https://github.com/nix-community/home-manager/blob/master/modules/lib/dag.nix), used for specifying that something should come after something else in a resulting string/file, overriding the order the module system might merge it in. See also [doc](https://nix-community.github.io/home-manager/#sec-option-types) and [usage example](https://github.com/nix-community/home-manager/blob/e83414058edd339148dc142a8437edb9450574c8/modules/programs/ssh.nix#L471-L485).

Considering the use in the module system, it might make more sense to write about the helpers not in the context of usage with the closure functions directly, but rather together with the module system. Maybe not in their doc comments, but in the nixos manual somewhere? What do you think?
