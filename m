From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-cargo-{tarball,vendor}: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 12:58:50 +0000
Message-ID: <361437.c2514495037@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437#issuecomment-2514495037
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really dislike default parameters combined with `@args`.

While I truly empathize with that dislike, I got over it by imagining the following rewrite in my head each time:

```nix
{
  name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
  pname ? null,
  version ? null,
  hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
  src ? null,
  srcs ? [ ],
  patches ? [ ],
  sourceRoot ? "",
  cargoRoot ? "",
  nativeBuildInputs ? [ ],
  ...
}@args:
```

turns into:

```nix
args:

let
  name = args.name or (if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps");
  pname = args.pname or null;
  version = args.version or null;
  hash = args.hash or throw "fetchCargoVendor requires a `hash` value to be set for ${name}";
  src = args.src or null;
  srcs = args.srcs or [ ];
  patches = args.patches or [ ];
  sourceRoot = args.sourceRoot or "";
  cargoRoot = args.cargoRoot or "";
  nativeBuildInputs = args.nativeBuildInputs or [ ];
in
```

Somehow, having the defaults be "just" name bindings in a `let` block satisfies me in a way that the alternate model (actual values in an attrset) does not.

That being said, the value is only low to moderate making `builtins.functionArgs` work a certain way.
