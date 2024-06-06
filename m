From: "jonas-w" <jonas-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add / run packages with pixi
Date: Thu, 06 Jun 2024 10:42:06 +0000
Message-ID: <316443.c2151963505@nixpkgs.nixlore.dev>
In-Reply-To: <316443@nixpkgs.nixlore.dev>
References: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443#issuecomment-2151963505
X-GitHub-Login: jonas-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that pixi requires a similar workflow as conda with nix, therefore expecting an FHS user environment created with a pixi-shell command (or similar, since it's a bit confusing). Inside this environment, it should be possible to add / execute packages.

Yes, correct. I just solved this by first creating a nix FHS shell, with the following `flake.nix`:
```nix
{
  description = "pixi env";
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    { flake-utils, nixpkgs, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        fhs = pkgs.buildFHSUserEnv {
          name = "pixi-env";

          targetPkgs = _: [ pkgs.pixi ];
        };
      in
      {
        devShell = fhs.env;
      }
    );
}
```

Drop this in your python project, and then execute `nix develop`. (You'll need flake support activated)
This is the same way I use conda/micromamba.

I also have not that much experience with NixOS, but I don't think that this can be solved in the pixi package itself.
