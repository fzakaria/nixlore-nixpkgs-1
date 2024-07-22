From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 13:05:17 +0000
Message-ID: <329008.c2242912723@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2242912723
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that the built result is the same on my system using `diff`, so presumably this change should be pretty safe.
```nix
# default.nix
let
  pkgs = import <nixpkgs> { };
  epkgs = pkgs.emacs.pkgs;
  # builder = pkgs.emacs.pkgs.trivialBuild;
  builder = epkgs.melpaBuild;
in
rec {
  promise = builder {
    pname = "promise";
    version = "1";
    src = pkgs.fetchFromGitHub {
      owner = "bendlas";
      repo = "emacs-promise";
      rev = "4da97087c5babbd8429b5ce62a8323b9b03c6022";
      sha256 = "0yin7kj69g4zxs30pvk47cnfygxlaw7jc7chr3b36lz51yqczjsy";
    };
    # add missing dependency async
    packageRequires = [ epkgs.async ];
    postPatch = ''
      substituteInPlace promise.el \
        --replace-fail "(require 'promise-done)" "(require 'promise-done) (require 'async)"
    '';
  };  

  semaphore = builder {
    pname = "semaphore";
    version = "1";
    packageRequires = [ promise ];
    src = pkgs.fetchFromGitHub {
      owner = "webnf";
      repo = "semaphore.el";
      rev = "93802cb093073bc6a6ccd797328dafffcef248e0";
      sha256 = "09pfyp27m35sv340xarhld7xx2vv5fs5xj4418709iw6l6hpk853";
    };
  };
}
```
```bash
nix build --include nixpkgs-system=/path/to/nixpkgs --file .
```
