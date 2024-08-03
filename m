From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: harper
Date: Sat, 03 Aug 2024 21:35:31 +0000
Message-ID: <330920.c2267166832@nixpkgs.nixlore.dev>
In-Reply-To: <330920@nixpkgs.nixlore.dev>
References: <330920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330920#issuecomment-2267166832
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add a PR if someone wants to become the maintainer. Looks pretty straight-forward to me.


`nix-init` gave me this output and it builds.
```nix
{ lib
, rustPlatform
, fetchFromGitHub
}:

rustPlatform.buildRustPackage rec {
  pname = "harper";
  version = "0.9.0";

  src = fetchFromGitHub {
    owner = "elijah-potter";
    repo = "harper";
    rev = "v${version}";
    hash = "sha256-LPDs+PUgHzrAT6Y3+YyA0FDbqyc31+cZR5v262kFxRI=";
  };

  cargoHash = "sha256-5go9yQwhZ19mGIfaBEeswbElcW9Z1hSi5+XN1Lc/3SU=";

  meta = with lib; {
    description = "The Grammar Checker for Developers";
    homepage = "https://github.com/elijah-potter/harper";
    license = licenses.asl20;
    maintainers = with maintainers; [ ];
    mainProgram = "harper";
  };
}
```
