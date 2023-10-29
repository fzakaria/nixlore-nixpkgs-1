From: "imrying" <imrying@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 20:42:39 +0000
Message-ID: <264148.c1784219791@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#issuecomment-1784219791
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 before creating the other pr, I wanted to try to update the code to your suggestions. I get an error though that I have tried to spend the last couple of hours fixing without any luck. Again quite new to all of this so it might be trivial. I get the following error after updating the functor to:
```nix
{ lib
, stdenv
, dtools
, dmd 
, dcompiler ? dmd
, dub 
, fetchgit
, removeReferencesTo
}:

```

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at /home/rying/block/nixpkgs/lib/customisation.nix:190:34:

          189|
          190|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                  ^
          191|

       … while evaluating a branch condition

         at /home/rying/block/nixpkgs/lib/customisation.nix:93:7:

           92|     in
           93|       if builtins.isAttrs result then
             |       ^
           94|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called without required argument 'lib'

       at /home/rying/block/nixpkgs/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix:1:1:

            1| { lib
             | ^
            2| , stdenv
```
