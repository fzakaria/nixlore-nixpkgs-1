From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 08:34:33 +0000
Message-ID: <323249.c2198047536@nixpkgs.nixlore.dev>
In-Reply-To: <323249@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#issuecomment-2198047536
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> package = (import nixpkgsPr { }).ollama;
> ```

I'm using a flake so i get following errors

```nix
error:
       … while calling the 'head' builtin

         at /nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'currentSystem' missing

       at /nix/store/gnnnpxkb36m3cphyjv5hw0is8ki52567-source/pkgs/top-level/impure.nix:17:43:

           16|   # (build, in GNU Autotools parlance) platform.
           17|   localSystem ? { system = args.system or builtins.currentSystem; }
             |                                           ^
           18|

```
