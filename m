From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Function for transforming store path contents
Date: Tue, 31 Oct 2023 16:27:50 +0000
Message-ID: <264541.c1787565875@nixpkgs.nixlore.dev>
In-Reply-To: <264541@nixpkgs.nixlore.dev>
References: <264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264541#issuecomment-1787565875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk It doesn't have to be this exact interface, and maybe if we have the right use cases, there's a case to be made for a composable API to transform store paths too.

However I think even this very simple command-based API would be worth having, because it's currently not easily doable with other functions:
- `pkgs.srcOnly { src = pkgs.hello; }` doesn't quite work, because it doesn't support running a command. This could be supported by fixing its `installPhase` though, such that
  ```nix
  pkgs.srcOnly {
    src = pkgs.hello;
    postInstall = "...";
  }
  ```
  works. Still, `srcOnly` is weird in that it supports arbitrary attributes and passing those to `mkDerivation`. I'd rather deprecate it than make it be the default for store path transformations.
- The following doesn't quite work nicely, because it doesn't run any unpack phase on the source, so you'd have to manually `cp` and `chmod` the source
  ```nix
  pkgs.runCommand "..." {
    src = pkgs.hello;
  } ''
    ...
  ''
  ```
  This could also be fixed by making it run the standard unpack phase, such that the above works.

In comparison, having a new well-scoped function for just transforming a store path might be a really nice primitive to have.

Of course, _if_ we have any use cases that even need this, so far I don't know of any.
