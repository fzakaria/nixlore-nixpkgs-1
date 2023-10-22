From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Sun, 22 Oct 2023 13:56:41 +0000
Message-ID: <262623.c1774102558@nixpkgs.nixlore.dev>
In-Reply-To: <262623@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#issuecomment-1774102558
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a quick try with `programs.firefox.enable` and `programs.browserpass.enable`, but I'm getting:

```console
ivan@tobati:~/nixops/aij$ nixos-rebuild build
building Nix...
building the system configuration...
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

       error: value is a function while a set was expected
```
