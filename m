From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 21:49:56 +0000
Message-ID: <262600.c1773930464@nixpkgs.nixlore.dev>
In-Reply-To: <262600@nixpkgs.nixlore.dev>
References: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600#issuecomment-1773930464
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying again with the latest nixos-unstable-small (`44881e03af1c730cbb1d72a4d41274a2c957813a`) which includes that change, I get

```
error:
       … while calling the 'head' builtin

         at /home/ivan/nixops/aij/unstable/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while evaluating the attribute 'value'

         at /home/ivan/nixops/aij/unstable/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: undefined variable 'ff2mpv'

       at /home/ivan/nixops/aij/unstable/nixos/modules/programs/firefox.nix:227:34:

          226|           old.extraNativeMessagingHosts or []
          227|           ++ optional nmh.ff2mpv ff2mpv
             |                                  ^
          228|           ++ optional nmh.euwebid web-eid-app
```

I fixed that with https://github.com/NixOS/nixpkgs/pull/262617

But I still get the same error from the browserpass extension unless I set `nixpkgs.config.firefox.enableBrowserpass = true` too.
