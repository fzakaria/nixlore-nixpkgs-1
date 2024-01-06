From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages: update node-packages.nix
Date: Sat, 06 Jan 2024 20:12:44 +0000
Message-ID: <279022.c1879816547@nixpkgs.nixlore.dev>
In-Reply-To: <279022@nixpkgs.nixlore.dev>
References: <279022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279022#issuecomment-1879816547
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there might be regression in elm-land:

```
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/541a1x8svs27xsa81r72zc86j8axnzj7-elm-land-0.19.5.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR!
       > npm ERR!
       > npm ERR! NOTE: You can avoid npm entirely by downloading directly from:
       > npm ERR! https://github.com/elm/compiler/releases/tag/0.19.1
       > npm ERR! All this package does is distribute a file from there.
       > npm ERR!
       > npm ERR! --------------------------------------------------------------------------------
       > 
       > npm ERR! A complete log of this run can be found in: /build/.npm/_logs/2024-01-06T20_10_09_494Z-debug-0.log
       > 
       For full logs, run 'nix log /nix/store/541a1x8svs27xsa81r72zc86j8axnzj7-elm-land-0.19.5.drv'.
error: 1 dependencies of derivation '/nix/store/l1ldnr4rvjij8wq6d0g0pwp9i95im9rh-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/279022

1 package failed to build:
elmPackages.elm-land

```

To fix this try applying `patchNpmElm` in elm/default.nix.
