From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.tidymodels fails to load
Date: Thu, 03 Apr 2025 15:07:39 +0000
Message-ID: <395585.c2776106883@nixpkgs.nixlore.dev>
In-Reply-To: <395585@nixpkgs.nixlore.dev>
References: <395585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395585#issuecomment-2776106883
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce either in the flake you posted or with the shell below:

```nix
let
  pkgs = import (fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/b7ba7f9f45c5cd0d8625e9e217c28f8eb6a19a76.tar.gz";
  }) { };
in
pkgs.mkShell {
  packages = with pkgs; [
    R
    rstudio
    rPackages.tidymodels
  ];
}
```

I can launch either RStudio or R and load `tidymodels` just fine. See if the above works and/or try `nix flake update`.
