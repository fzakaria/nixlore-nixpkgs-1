From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to use clang to build rust packages
Date: Fri, 11 Oct 2024 02:16:51 +0000
Message-ID: <303796.c2406407510@nixpkgs.nixlore.dev>
In-Reply-To: <303796@nixpkgs.nixlore.dev>
References: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796#issuecomment-2406407510
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeRustPlatform` isn't what needs to have stdenv overridden. `pkgs/development/compilers/rust/default.nix` imports `pkgs/build-support/rust/lib/default.nix` which the rust lib takes in stdenv. Which the rust default file is imported from `pkgs/development/compilers/rust/1_80.nix`.
