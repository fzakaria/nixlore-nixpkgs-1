From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pitivi, python311Packages.librosa
Date: Mon, 29 Apr 2024 17:37:55 +0000
Message-ID: <306859.c2083290050@nixpkgs.nixlore.dev>
In-Reply-To: <306859@nixpkgs.nixlore.dev>
References: <306859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306859#issuecomment-2083290050
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @me00001 I'm not able to reproduce this issue.

Thing is, I'm not on the unstable channel like you but I've used this built script (running `nix-shell script.nix` in order to pull the latest unstable Nixpkgs sources :
```nix
let
  unstableTarball =
    fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz;
  pkgs = import <nixpkgs> {}; 
  unstable = import unstableTarball {};

  shell = pkgs.mkShell {
    buildInputs = [ unstable.pitivi unstable.librsvg ];
  };  
in shell
```
Pitivi fails to launch but still the error is different, it is not due to a build failure on my side.

EDIT:
I'm sorry I didn't check the repo : https://github.com/NixOS/nixpkgs-channels it is deprecated and explains why I couldn't reproduce the error.
The new repo is current one, I got bitten by too old information on discourse : https://github.com/NixOS/nixpkgs
