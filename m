From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 11:51:36 +0000
Message-ID: <298449.c2017830428@nixpkgs.nixlore.dev>
In-Reply-To: <298449@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#issuecomment-2017830428
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how to fix your derivation:

```nix
{ lib
, stdenv
, fetchFromGitHub
, autoreconfHook
, flex
, bison
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "myanon";
  version = "0.5";

  src = fetchFromGitHub {
    owner = "ppomes";
    repo = "myanon";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-tTGr8bTxZc75GYhpJ0uzpkPtMB3r/DXRMNqSlG+1eaA=";
  };

  nativeBuildInputs = [
    autoreconfHook
    flex
    bison
  ];

  meta = {
    description = "Myanon is a mysqldump anonymizer, reading a dump from stdin, and producing on the fly an anonymized version to stdout";
    homepage = "https://ppomes.github.io/myanon/";
    license = lib.licenses.bsd3;
    mainProgram = "myanon";
    platforms = lib.platforms.unix;
  };
})
```
