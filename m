From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Tue, 22 Oct 2024 10:19:38 +0000
Message-ID: <341199.c2428886329@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2428886329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix has optimizations for the positional style, so I would expect  `_module: prefix: modules: configs:`  to be faster, unfortunately.
Good thing these are internal.

I've changed the prefix to contain the option path. Feels like cheating, but it results in much better errors:

```nix
nix-repl> :p (evalModules { modules = [ {
    options.foo = mkOption { };
    options._module.optionMeta.wonk = mkOption { };
  } ]; }).options.foo.meta
error: The option `options.foo.meta.wonk' was accessed but has no value defined. Try setting the option.
```

Other error improvements may have to go into follow-ups, but I'm curious what they are and whether this solves a large part of it.
