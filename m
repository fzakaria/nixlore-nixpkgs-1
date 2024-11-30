From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: any-sync
Date: Sat, 30 Nov 2024 05:26:49 +0000
Message-ID: <358454.c2508839197@nixpkgs.nixlore.dev>
In-Reply-To: <358454@nixpkgs.nixlore.dev>
References: <358454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358454#issuecomment-2508839197
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working derivation with no build outputs, maybe you can try it out and see if it works as intended

```nix
{
  lib,
  fetchFromGitHub,
  buildGoModule,
}:

buildGoModule rec {
  pname = "any-sync";
  version = "0.5.20";

  src = fetchFromGitHub {
    owner = "anyproto";
    repo = "any-sync";
    rev = "refs/tags/v${version}";
    hash = "sha256-wA8V/EFPDhzyNa4nc6NpQfH1KaClt0a8JAsWY7sPqz0=";
  };

  vendorHash = "sha256-az30eFqJ77j5O+/PFIFEs9vNDz5DzdC7jJzug4P86i4=";
}

```
