From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.astropy-helpers: cannot be installed
Date: Mon, 14 Jul 2025 14:48:17 +0000
Message-ID: <424288.c3069888919@nixpkgs.nixlore.dev>
In-Reply-To: <424288@nixpkgs.nixlore.dev>
References: <424288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424288#issuecomment-3069888919
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream repository is archived. The last version of python this package supports is 3.11: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/astropy-helpers/default.nix#L15
> 
> If you have a good reason to use it with py3.13, I can try to patch it.



> Please test out if everything works as expected for you [#424335](https://github.com/NixOS/nixpkgs/pull/424335)

Thanks, it works!

The flake that I use to perform the testing:

```nix
{
  description = "Test astropy-helpers from PR fork with Python 3.13";

  inputs = {
    patchedNixpkgs.url = "github:amadejkastelic/nixpkgs/astropy-helpers-fix";
    
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, patchedNixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import patchedNixpkgs {
          inherit system;
        };

        python = pkgs.python313;

        
        python-with-packages = python.withPackages (ps: with ps; [
          astropy-helpers
          ipython # optional: for testing
        ]);
      in {
        devShells.default = pkgs.mkShell {
          name = "astropy-helpers-test-shell";
          packages = [ python-with-packages ];
          shellHook = ''
            echo "Ready: try 'python -c \"import astropy_helpers\"'"
          '';
        };

        packages.default = python-with-packages;
      }
    );
}
```
