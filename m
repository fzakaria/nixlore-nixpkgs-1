From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Mon, 16 Jun 2025 12:11:24 +0000
Message-ID: <415770.c2976395346@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2976395346
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like @sarahec already set chromadb_0 [last week](2e6caf7dcf5ab710d45451ea048b8554da609cc4)

Getting the `Error while finding module specification for 'chromadb.cli.cli' (ModuleNotFoundError: No module named 'chromadb')` from both stable vectorcode 0.6.7 and unstable 0.6.10

I had to install from unstable `vectorcode` and `python3Packages.chromadb_0`, then exec `chroma run` in order for `vectorcode vectorize` to work.

Edit: finally understood @auipga's message about the chromadb service.

Works with this setup.
```nix
  services.chromadb = {
    enable = true;
    package = pkgs.userPkgs.python3Packages.chromadb_0;
  };

  home.packages = [
    pkgs.userPkgs.vectorecode
  ];
```

In projects using `.env` files, vectorize fails with error
```
ImportError: python-dotenv is not installed, run `pip install pydantic[dotenv]`
```
maybe we should have it installed in vectorize.nix as well? 
edit: I see it's been reported in #412043 already
