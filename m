From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Add custom component ntfy
Date: Wed, 08 May 2024 15:49:01 +0000
Message-ID: <310132.c2100885718@nixpkgs.nixlore.dev>
In-Reply-To: <310132@nixpkgs.nixlore.dev>
References: <310132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310132#issuecomment-2100885718
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi:
```nix
ntfy = callPackage ./nfty {};
```
Misspelled `ntfy` seems to break things (or at least `nixpkgs-review` eval does not work):
```text
error:
       … from call site

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/pkgs/servers/home-assistant/custom-components/default.nix:35:10:

           34|
           35|   ntfy = callPackage ./nfty {};
             |          ^
           36|

       … while calling 'callPackageWith'

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/lib/customisation.nix:225:10:

          224|         # Filter out arguments that have a default value
          225|         (filterAttrs (name: value: ! value)
             |          ^
          226|         # Filter out arguments that would be passed

       … while calling 'filterAttrs'

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/lib/attrsets.nix:646:5:

          645|     pred:
          646|     set:
             |     ^
          647|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … from call site

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/lib/customisation.nix:215:15:

          214|       f = if isFunction fn then fn else import fn;
          215|       fargs = functionArgs f;
             |               ^
          216|

       … while calling 'functionArgs'

         at /home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/lib/trivial.nix:913:18:

          912|   */
          913|   functionArgs = f:
             |                  ^
          914|     if f ? __functor

       error: getting status of '/home/ghpzin/.cache/nixpkgs-review/pr-305026-3/nixpkgs/pkgs/servers/home-assistant/custom-components/nfty': No such file or directory
https://github.com/NixOS/nixpkgs/pull/305026 failed to build: Failed to list packages: nix-env failed with exit code 1
```
