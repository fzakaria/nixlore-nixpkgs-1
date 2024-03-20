From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document name binding for buildPythonPackage
Date: Wed, 20 Mar 2024 03:43:08 +0000
Message-ID: <297347.c2008617975@nixpkgs.nixlore.dev>
In-Reply-To: <297347@nixpkgs.nixlore.dev>
References: <297347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297347#issuecomment-2008617975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation does indeed live in  `mk-python-derivation.nix`, only the name binding is in `python-package-base.nix`.

```nix
  mkPythonDerivation = if python.isPy3k then
    ./mk-python-derivation.nix
  else
    ./python2/mk-python-derivation.nix;

  buildPythonPackage = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
    inherit namePrefix;     # We want Python libraries to be named like e.g. "python3.6-${name}"
    inherit toPythonModule; # Libraries provide modules
  }));
```
