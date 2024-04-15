From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cornelis: init at 2024-04-08
Date: Mon, 15 Apr 2024 22:59:37 +0000
Message-ID: <304335.c2057951173@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335#issuecomment-2057951173
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your derivation can be a lot simpler. This worked for me:
```nix
{ haskellPackages, fetchFromGitHub }:

let
  pname = "cornelis";
  src = fetchFromGitHub {
    owner = "isovector";
    repo = pname;
    rev = "9d3347e7d8589a28bcdd283001367d60bacf6b05";
    hash = "sha256-KaAhKeESwOQ0R0vxeAO/CDPiPimiemoARyr0uIVTQ4w=";
  };
in

haskellPackages.callCabal2nix pname src {}
```
