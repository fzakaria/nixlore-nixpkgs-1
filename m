From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tabby (ai coding assistant) segmentation fault
Date: Mon, 12 Aug 2024 10:17:04 +0000
Message-ID: <333538.c2283587135@nixpkgs.nixlore.dev>
In-Reply-To: <333538@nixpkgs.nixlore.dev>
References: <333538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333538#issuecomment-2283587135
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @wsxiaoys on this, also because since we already have `ollama` packaged in nix as a daemon, it's very easy to just offload the inference part to that. In fact, locally, I built tabby with the flake below, and I'm relying on ollama for inference via tabby's configuration option.
```nix
{
  description = "tabbyML build";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          rustc
          cargo
          protobuf
          sqlite
          graphviz
          openssl.dev
          pkg-config
        ];
      };
    };
}
```
