From: "shriv" <shriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Fri, 08 Nov 2024 05:10:44 +0000
Message-ID: <345140.c2463779480@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2463779480
X-GitHub-Login: shriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @detroyejr  and @b-rodrigues. I'm trying to install `positron-bin` from a flake and I get the following when running `nix develop`. 
```
error: builder for '/nix/store/dl901bwaiis55fvdwp239w58gfl2brb6-positron-bin-2024.11.0-116.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Builder called die: Cannot wrap '/nix/store/gcx4lnh11zjzq6lzps0zyi76rr81qbvc-positron-bin-2024.11.0-116/Applications/Positron.app/Contents/Resources/app/bin/code' because it is not an executable file
       > Backtrace:
       > 7 assertExecutable /nix/store/lh3cm2zvk29r5ff15rj3lz24m3978fcv-make-shell-wrapper-hook/nix-support/setup-hook
       > 217 wrapProgramShell /nix/store/lh3cm2zvk29r5ff15rj3lz24m3978fcv-make-shell-wrapper-hook/nix-support/setup-hook
       > 212 wrapProgram /nix/store/lh3cm2zvk29r5ff15rj3lz24m3978fcv-make-shell-wrapper-hook/nix-support/setup-hook
       > 1723 runPhase /nix/store/0c5hnhrh7sb6gsz1rjka2zhv48sfp9wf-stdenv-darwin/setup
       > 1759 genericBuild /nix/store/0c5hnhrh7sb6gsz1rjka2zhv48sfp9wf-stdenv-darwin/setup
       > 4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
       >
```

My `flake.nix`
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [
            "positron-bin"
          ];
        };

        R-dev = pkgs.rWrapper.override {
          packages = with pkgs.rPackages; [];
        };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            R-dev
            positron-bin
          ];
        };
      }
    );
}
```
