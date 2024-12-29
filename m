From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] text-engine: 0.1.1 -> 0.1.1-unstable-2024-09-16
Date: Sun, 29 Dec 2024 13:02:12 +0000
Message-ID: <369058.c2564718159@nixpkgs.nixlore.dev>
In-Reply-To: <369058@nixpkgs.nixlore.dev>
References: <369058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369058#issuecomment-2564718159
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paveloom aight, i was trying to make an overlay for this because of #369069 and ended up with:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      # until #369058 gets merged: https://nixpk.gs/pr-tracker.html?pr=369058
      text-engine = prev.text-engine.overrideAttrs (old: {
        src = prev.fetchFromGitHub {
          owner = "mjakeman";
          repo = "text-engine";
          rev = "4c26887556fd8e28211324c4058d49508eb5f557";
          hash = "sha256-0rMBz2s3wYv7gZiJTj8rixWxBjT6Dd6SaINP8kDbTyw=";
        };
        patches = [];
      });
    });
  ];
```

but in the process of doing so realised that `text-engine` isnt used anymore by it (hence, modifying `buildInputs` to swap it out [here](https://github.com/NixOS/nixpkgs/pull/369069#issuecomment-2564717939)).

it also doesn't appear to be used by any other package in nixpkgs (i think):

```sh
$ cd nixpkgs
$ grep -ri "text-engine" *
pkgs/by-name/gn/gnome-extension-manager/package.nix:  text-engine,
pkgs/by-name/gn/gnome-extension-manager/package.nix:    text-engine
pkgs/by-name/te/text-engine/package.nix:  pname = "text-engine";
pkgs/by-name/te/text-engine/package.nix:      url = "https://github.com/mjakeman/text-engine/commit/749c94d853c0b0e29e79a1b270ec61947b65c319.patch";
pkgs/by-name/te/text-engine/package.nix:    mainProgram = "text-engine-demo";
pkgs/by-name/te/text-engine/package.nix:    homepage = "https://github.com/mjakeman/text-engine";
```
