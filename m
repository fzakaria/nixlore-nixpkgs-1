From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Fri, 05 Jan 2024 06:36:29 +0000
Message-ID: <274179.c1878197002@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#issuecomment-1878197002
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one consequence of refactoring this to have it's own inner function is that the inner function is now part of eval errors:

```
         at «string»:1:1:

            1| callFunction ({ python3 }: "python3 path: ${python3}") { python310 = python39; }
             | ^

       … while calling 'callFunctionWith'

         at /home/jon/projects/nixpkgs/lib/customisation.nix:214:36:

          213|   */
          214|   callFunctionWith = autoArgs: fn: args:
             |                                    ^
          215|     callFunctionWithContinuation "callFunctionWith" lib.id autoArgs fn args;

       … from call site

         at /home/jon/projects/nixpkgs/lib/customisation.nix:215:5:

          214|   callFunctionWith = autoArgs: fn: args:
          215|     callFunctionWithContinuation "callFunctionWith" lib.id autoArgs fn args;
             |     ^
          216|

       … while calling 'callFunctionWithContinuation'

         at /home/jon/projects/nixpkgs/lib/customisation.nix:48:60:

           47|   # values. Allow for the expression to be a continuation (e.g. mkOverridable)
           48|   callFunctionWithContinuation = name: cont: autoArgs: fn: args:
             |                                                            ^
           49|     let
 ```
