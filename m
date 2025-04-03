From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport 24.11] jetbrains.plugins: update
Date: Thu, 03 Apr 2025 12:32:16 +0000
Message-ID: <393659.c2775641345@nixpkgs.nixlore.dev>
In-Reply-To: <393659@nixpkgs.nixlore.dev>
References: <393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393659#issuecomment-2775641345
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I could fix the issue. Indeed only one commit was missing. This PR brings `release-24.11` to the state `master` had at 8th of March.
Part of the problem during my test is that `idea-community` [defaults to the source build on linux and the binary on darwin](https://github.com/NixOS/nixpkgs/blob/release-24.11/pkgs/applications/editors/jetbrains/default.nix#L275-L279).
But with explicitly stating to use the binary version (the source build still uses an older build) this can be worked around against.

@Kernald and @ThwyIgo, could you please test this PR again? Sorry again for the disruption and it took so long for me to finally find time to properly clean up this mess I did.

I built this flake I use with `nix flake develop` for testing with the combinations problems were reported with.
```nix
{
  description = "JetBrains IDEA with specific plugins using a specific nixpkgs branch";

  inputs = {
    # Define the specific nixpkgs branch you want to use.
    nixpkgs = {
      url = "path:<local_path>";
    };
    flake-utils = {
      url = "github:numtide/flake-utils";
    };
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system: 
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
      devShell = pkgs.mkShell {
        packages = [
          # (pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-bin ["github-copilot"])
          # (pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate ["github-copilot"])
          # (pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-bin [ "go" "nixidea" "python" "rust" ])
          (pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate [ "go" "nixidea" "python" "rust" ])
        ];
      };
    });
}
```
