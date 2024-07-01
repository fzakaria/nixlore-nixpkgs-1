From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 16:21:42 +0000
Message-ID: <323696.rc1661285924@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1660589851@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1660589851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1661285924
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/default.nix b/pkgs/by-name/li/liana/default.nix

I renamed it because as soon as I added the entries to `all-packages.nix`, I started getting the following error:
```
$ nix-build -A liana
error:
       … while evaluating a branch condition

         at /home/plebhash/develop/nixpkgs/lib/customisation.nix:263:8:

          262|
          263|     in if missingArgs == {}
             |        ^
          264|        then makeOverridable f allArgs

       … while calling the 'listToAttrs' builtin

         at /home/plebhash/develop/nixpkgs/lib/attrsets.nix:647:5:

          646|     set:
          647|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |     ^
          648|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: opening file '/home/plebhash/develop/nixpkgs/pkgs/by-name/li/liana/default.nix': No such file or directory

```
