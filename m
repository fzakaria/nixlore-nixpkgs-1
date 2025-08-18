From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Mon, 18 Aug 2025 16:12:11 +0000
Message-ID: <369860.c3197560744@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-3197560744
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having similar issue, with pre-commit somehow breaking the tests based on the `pytest-docker-compose-v2`.
~~However the wrapper above does not seem to fix it.~~
The wrapper above does seem to work, though it causes some extra downloads of things

This seems to work without having to modify the overlay:
```nix
pre-commit = pkgs.runCommand "pre-commit" { } ''
    mkdir -p $out/bin
    cp ${pkgs.pre-commit}/bin/pre-commit $out/bin/pre-commit
  '';
```
