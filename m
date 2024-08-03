From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Sat, 03 Aug 2024 07:34:30 +0000
Message-ID: <329838.c2266620853@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2266620853
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. I just ran into it with the new llvmPackages_git 19 -> 20 update in nixpkgs 🤔  
```nix
let
    nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/90d02f008685aa188baab45b75d9d722a5a26e73.tar.gz";
    pkgs = (import nixpkgs {
        system = builtins.currentSystem;

        overlays = [
            (final: super: {
                llvmPackages = super.llvmPackages_git;
            })
        ];
    }).pkgsLLVM;
in pkgs.llvmPackages.compiler-rt
```
Hopefully the above nix file will be allow someone to reproduce it.
