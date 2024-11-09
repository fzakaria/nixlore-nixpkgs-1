From: "shriv" <shriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 09 Nov 2024 05:17:31 +0000
Message-ID: <345140.c2466055558@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2466055558
X-GitHub-Login: shriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing @detroyejr  and @rpodcast :-) Much appreciated! 
I tried the following `flake.nix` on two different Macs; one with Sonoma 14.5 and the other with Seqouia 15.1 (my original test laptop) since I only upgraded OS a couple of days ago. The error appears on both, even with the addition of `httr` as suggested above. Let me know if there is anything else I can test :-) 

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:

  flake-utils.lib.eachDefaultSystem (system:
    let
	allow-unfree = pkg: builtins.elem (nixpkgs.lib.getName pkg) [ "positron-bin" ];
	pkgs = import nixpkgs { inherit system;
							config.allowUnfreePredicate = allow-unfree;
							};
	R-dev = pkgs.rWrapper.override {
        packages = with pkgs.rPackages; [
          httr
        ];
      };
    in {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          R-dev
          positron-bin
        ];
      };
    });
}
```
