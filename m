From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: 1.0.4 -> 1.0.5
Date: Sun, 19 Oct 2025 17:48:23 +0000
Message-ID: <404723.rc2443416212@nixpkgs.nixlore.dev>
In-Reply-To: <404723.rc2441586799@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev> <404723.rc2441586799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723#discussion_r2443416212
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix

> Just `toString [...]` is the same as `concatStringsSep " " [...]`, but a bit shorter.

They’re not the same; `toString` has various strange behaviours and pitfalls:

```
nix-repl> toString [ ./. ] 
"/private/var/folders/1v/jtp_4pzx7xq371f8j_xdnrvm0000gn/T/tmp.egMUgZRhSB"

nix-repl> lib.concatStringsSep " " [ ./. ]
"/nix/store/ba9x9mg2i0z3hxw5smrdwzkp0xmcazw8-tmp.egMUgZRhSB"

nix-repl> toString [ [ "a" ] "b" ]           
"a b"

nix-repl> lib.concatStringsSep " " [ [ "a" ] "b" ]
error:
       … while calling the 'concatStringsSep' builtin
         at «string»:1:1:
            1| lib.concatStringsSep " " [ [ "a" ] "b" ]
             | ^

       … while evaluating one element of the list of strings to concat passed to builtins.concatStringsSep

       error: cannot coerce a list to a string: [ "a" ]

nix-repl> toString [ "a" false "b" ]
"a  b"

nix-repl> toString [ "a" true "b" ]  
"a 1 b"

nix-repl> lib.concatStringsSep " " [ "a" false "b" ]
error:
       … while calling the 'concatStringsSep' builtin
         at «string»:1:1:
            1| lib.concatStringsSep " " [ "a" false "b" ]
             | ^

       … while evaluating one element of the list of strings to concat passed to builtins.concatStringsSep

       error: cannot coerce a Boolean to a string: false

nix-repl> lib.concatStringsSep " " [ "a" true "b" ]  
error:
       … while calling the 'concatStringsSep' builtin
         at «string»:1:1:
            1| lib.concatStringsSep " " [ "a" true "b" ]
             | ^

       … while evaluating one element of the list of strings to concat passed to builtins.concatStringsSep

       error: cannot coerce a Boolean to a string: true

nix-repl> toString [ "a" null "b" ]
"a  b"

nix-repl> lib.concatStringsSep " " [ "a" null "b" ]  
error:
       … while calling the 'concatStringsSep' builtin
         at «string»:1:1:
            1| lib.concatStringsSep " " [ "a" null "b" ]
             | ^

       … while evaluating one element of the list of strings to concat passed to builtins.concatStringsSep

       error: cannot coerce null to a string: null
```

I would say `concatStringsSep` is better, as it does not mask type errors and does not have the broken `toString` behaviour on path values. However, if they were the same, this would fall under https://github.com/NixOS/nixpkgs/pull/445898; please don’t leave style nitpick reviews about things there’s no consensus for.

If you want people to use `toString` over `concatStringsSep`, you can open a PR to document it in our contributing documentation so that it can be discussed there. These types of reviews are discouraging for contributors and lead to bikeshedding arguments, without improving code quality.

Note that the `concatStringsSep` call is already present in the existing package and is not affected by the suggested change here, so it would be inappropriate to ask this unrelated PR to change it regardless.
