From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Sat, 11 May 2024 09:13:14 +0000
Message-ID: <305316.r2051163099@nixpkgs.nixlore.dev>
In-Reply-To: <305316@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#pullrequestreview-2051163099
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Alright, i did some testing and this is what i found:
you can indeed override the python version and libraries, though a bit awkward: 
```nix
programs.xonsh.package = let xonsh = pkgs.xonsh.override { python3Packages = pkgs.python312Packages; }; in xonsh.wrapper.override {
          inherit xonsh;
          extraPackages =
            ps: with ps; [
              requests
              matplotlib
              numpy
              scipy
              pygobject3
            ];
        };
```
the used python version can be checked by `import sys; print(sys.executable)`, it'll print the store path of the used python.

Keep in mind the prompt toolkit that was pinned here does not yet fully support python 3.12, this is more a PoC and test whether it is possible rather than a serious suggestion.

Overriding python libraries still works, though obviously you have to override on the wrapper. That is honestly completely fine, its documented in the example. It might however break users config, so whether this can be merged before 24.05 is released is questionable.

Importing xonsh as a python library works, thoguh i never used xonsh as a python library so i can't say i tested that much.

Xonsh itself starts entirely fine, reports as version 0.16.0 and builds xonsh and prompt toolkit 3.0.39 just fine.

Built and tested on x86-64_linux.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
