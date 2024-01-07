From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Sun, 07 Jan 2024 21:44:42 +0000
Message-ID: <268731.c1880185520@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1880185520
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some investigations that might help:
The example from @torgeir is not failing for depending on pip. `nix-shell -f torgeir-example.nix --show-trace` shows `black` -> `aiohttp` -> `trustme` -> `pyopenssl` -> `sphink-hook` so similar problem but not pip related.

Things depending on `sphinxhook` and `sphinx-*` packages directly require adding back an older copy of `sphinx` and updating python things `< 3.8` to use those. That set of work is larger than just `pip` and I'm not sure where in the current python machinery that work would best land.

Here's a shell example that can override pip to cut out the change in https://github.com/NixOS/nixpkgs/pull/250398:
```nix
{ pkgs ? import <nixpkgs> { 
  overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (
          python-final: python-prev: {
            pip = (python-prev.pip.overrideAttrs(old:{
              postBuild = "";
              outputs = ["out"];
              dist = "py38";
            })).override { sphinx = null; };
          }
        )
      ];
    })
  ];
}}:
with pkgs;
mkShell {
  packages = with pkgs;
    [ (python38.withPackages (ps: with ps; [ pip ])) ];
}
```
Python 3.8 appears to only be receiving emergency security fixes at this point. https://devguide.python.org/versions/. Bugfix releases ended ~may 2021 https://peps.python.org/pep-0569/. It's not technically eol just ~9 months and no emergencies away.
