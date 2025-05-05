From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 06:05:49 +0000
Message-ID: <403862.c2849994353@nixpkgs.nixlore.dev>
In-Reply-To: <403862@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#issuecomment-2849994353
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You still should incorporate this feedback so that any form of tests are run: https://github.com/NixOS/nixpkgs/pull/403862/files#r2072626252 Please resolve all completed conversations so we can see if there is anything outstanding.
> 
> You also have to split your commit into two separate ones; One to add yourself to the maintainer-list à la `maintainer-list: add ivalery111`, and the second one with your new package.
> 
> I also recommend adding `passthru.updateScript = nix-update-script { };` to the package so you can receive semi-automated updates.

```
$ nix-shell -p nix-update
...

[nix-shell]: $ nix-build -A sobjectizer
error:
       … while evaluating a branch condition
         at /home/v/src/github/nixpkgs/lib/customisation.nix:305:5:
          304|     in
          305|     if missingArgs == { } then
             |     ^
          306|       makeOverridable f allArgs

       … while calling the 'removeAttrs' builtin
         at /home/v/src/github/nixpkgs/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'nix-update-script'
       at /home/v/src/github/nixpkgs/pkgs/by-name/so/sobjectizer/package.nix:39:27:
           38|
           39|   passthru.updateScript = nix-update-script { };
             |                           ^
           40|

```

Sadness...

**UPD:**
All good with pkgs.nix-update-script { };  :)
