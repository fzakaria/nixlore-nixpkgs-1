From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPythonPrograms does not work on scripts
Date: Mon, 27 Nov 2023 22:36:58 +0000
Message-ID: <269198.c1828742507@nixpkgs.nixlore.dev>
In-Reply-To: <269198@nixpkgs.nixlore.dev>
References: <269198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269198#issuecomment-1828742507
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I have seen, something very similar to this is used when wrapping a python package:
```
makeWrapper some_script \
    --prefix PATH : $program_PATH \
    --prefix PYTHONPATH : "$program_PYTHONPATH" \
```
link: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh
link: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap-python.nix

`program_PATH` and `program_PYTHONPATH` are populated in `fixupPhase` so this should go into `postFixup`.

AFAIK `program_PATH` will contain the `/bin` of its `buildInputs` and also `/bin` of `python3`

This solution is not the prettiest, but I think it's the closest to the original wrapping logic

As for breaking changes: I think if there is one, it will address these kinds of scripts.
