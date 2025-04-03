From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport 24.11] jetbrains.plugins: update
Date: Thu, 03 Apr 2025 15:56:06 +0000
Message-ID: <393659.c2776262450@nixpkgs.nixlore.dev>
In-Reply-To: <393659@nixpkgs.nixlore.dev>
References: <393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393659#issuecomment-2776262450
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JuliusFreudenberger
idea-ultimate and pycharm-professional are now working perfectly, but both idea-community and idea-community-bin aren't building with some plugins.
This is the flake I used:
```nix
{
  description = "JetBrains IDEs";

  inputs = {
    nixpkgs.url = "github:JuliusFreudenberger/nixpkgs/backport-389747";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }: 
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      idea = pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate ["go" "nixidea" "python" "rust" "github-copilot"];
      idea-c = pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community ["go" "nixidea" "python" "rust" "github-copilot"];
      idea-c-b = pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-bin ["go" "nixidea" "python" "rust" "github-copilot"];
      pycharm = pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.pycharm-professional ["nixidea" "github-copilot"];
    in {
      devShell = with pkgs; mkShell {
        buildInputs = [
          jdk21_headless
          jdk17_headless
          python3
        ];

        packages = [
          idea idea-c idea-c-b pycharm
        ];
      };
    });
}
```
The build fails with `error: Plugin with id 9568 does not support IDE idea-community`.

I tried removing plugins one by one, and found out `go`, `python` and `rust` are the ones not working, but they don't work even on nixpkgs-unstable, so there's that.
