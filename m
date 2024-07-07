From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Sun, 07 Jul 2024 14:41:09 +0000
Message-ID: <325279.c2212472997@nixpkgs.nixlore.dev>
In-Reply-To: <325279@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#issuecomment-2212472997
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a nix flake for testing this pull request.

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/a606917cdd7c4c27267747708ad4df97fe61cfe3";
  };

  outputs = { self, nixpkgs }: {
    devShells.x86_64-linux.default = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in pkgs.mkShell {
      buildInputs = [
        (pkgs.python3.withPackages (ps: with ps; [
          jupyter
          jupysql
        ])
      )];
    };
  };
}
```

The notebook can then be launched with:

```sh
nix develop
jupyter notebook
```

Brief test:

![17203610817254](https://github.com/NixOS/nixpkgs/assets/1449319/5682288a-facb-49b3-94f8-ad8f1cc398e0)
