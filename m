From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serie: init at 0.1.0
Date: Mon, 29 Jul 2024 15:19:42 +0000
Message-ID: <330843.c2256223678@nixpkgs.nixlore.dev>
In-Reply-To: <330843@nixpkgs.nixlore.dev>
References: <330843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330843#issuecomment-2256223678
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look right.
Here's the result I'm getting after formatting:

```nix
{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:

rustPlatform.buildRustPackage rec {
  pname = "serie";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "lusingander";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-81DXu5SSL5TWtnIDBWCWlatRtEL00h4vOnRA0HuTInQ=";
  };

  cargoHash = "sha256-Vx3UGsWvudW33CFGU8rS+QCANxG7aXBf0zkYJxcUVps=";

  # requires a git repository
  doCheck = false;

  meta = with lib; {
    description = "A rich git commit graph in your terminal, like magic";
    homepage = "https://github.com/lusingander/serie";
    license = with licenses; [ mit ];
    maintainers = with maintainers; [ matthiasbeyer ];
    mainProgram = "serie";
  };
}
```
