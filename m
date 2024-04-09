From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support using system fonts in Steam interface
Date: Tue, 09 Apr 2024 03:55:40 +0000
Message-ID: <302591.c2044104047@nixpkgs.nixlore.dev>
In-Reply-To: <302591@nixpkgs.nixlore.dev>
References: <302591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302591#issuecomment-2044104047
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not eval for me on 0c165dec843e9aa71379c4928df273b5ea8b7df7. Is the steam module tested?

```
error:
       … while calling the 'head' builtin

         at /nix/store/j0dd6cvy5nfv70v5nvsx0glrfc2is0k6-source/lib/attrsets.nix:1541:11:

         1540|         || pred here (elemAt values 1) (head values) then
         1541|           head values
             |           ^
         1542|         else

       … while evaluating the attribute 'value'

         at /nix/store/j0dd6cvy5nfv70v5nvsx0glrfc2is0k6-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attempt to call something which is not a function but a list

       at /nix/store/j0dd6cvy5nfv70v5nvsx0glrfc2is0k6-source/pkgs/games/steam/fhsenv.nix:47:8:

           46|     sqlite
           47|   ] ++ extraPkgs pkgs;
             |        ^
           48|

```
