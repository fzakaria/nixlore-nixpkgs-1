From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Sat, 15 Mar 2025 16:13:14 +0000
Message-ID: <306953.c2726760860@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2726760860
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva the error says you're passing this stdenv to a derivation that has `NIX_CFLAGS_COMPILE` directly in its arguments rather than in `env`; you'll have to handle both cases; probably something like

```nix
extendMkDerivationArgs (args:
  let
    diff =
    if (args ? env && args.env ? NIX_CFLAGS_COMPILE) then
    { env.NIX_CFLAGS_COMPILE = args.NIX_CLAGS_COMPILE + "..."; }
    else if (args ? NIX_CFLAGS_COMPILE && builtins.isList args.NIX_CFLAGS_COMPILE)
    { /* ... */ }
    else if (args ? NIX_CFLAGS_COMPILE && builtins.isString args.NIX_CFLAGS_COMPILE)
    { /* ... */ }
    else
    { /* ... */ };
  in recursiveUpdate args diff
) stdenv
```
