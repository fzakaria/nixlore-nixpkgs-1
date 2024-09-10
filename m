From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mpvScripts.autosub
Date: Tue, 10 Sep 2024 02:30:39 +0000
Message-ID: <336986.c2339487902@nixpkgs.nixlore.dev>
In-Reply-To: <336986@nixpkgs.nixlore.dev>
References: <336986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336986#issuecomment-2339487902
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this looks neat. I think I'll test this a while with 
```nix
  home.file.".config/mpv/scripts/autosub.lua".source = let
    patched = pkgs.stdenv.mkDerivation {
      name = "mpv-autosub-git";
      src = pkgs.fetchFromGitHub {
        owner = "davidde";
        repo = "mpv-autosub";
        rev = "35115355bd339681f97d067538356c29e5b14afa";
        hash = "sha256-BKT/Tzwl5ZA4fbdc/cxz0+CYc1zyY/KOXc58x5GYow0=";
      };
      prePatch = ''
        substituteInPlace autosub.lua --replace-fail \
          "local subliminal = '/home/david/.local/bin/subliminal'" \
          "local subliminal = '${lib.getExe' pkgs.python3.pkgs.subliminal "subliminal"}'"
      '';
      buildPhase = "";
      installPhase = "install -Dt $out/mpv/scripts autosub.lua";
    };
  in "${patched}/mpv/scripts/autosub.lua";
```
and then think about packaging it.

Shouldn't be too difficult, there's [existing architecture](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/video/mpv/scripts) for mpv scripts. There's two small oofs, which is
* Subliminal is marked as broken, but builds fine, the test failures are gone. Haven't tested whether it works.
* The script suggests setting some optional credentials directly in the script. Might be nice if upstream could be petitioned to implement an alternative mechanism for that (anything from .netrc to some keyring)
