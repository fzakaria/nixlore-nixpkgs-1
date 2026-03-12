From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dynamorio
Date: Thu, 12 Mar 2026 07:00:37 +0000
Message-ID: <298415.c4044443564@nixpkgs.nixlore.dev>
In-Reply-To: <298415@nixpkgs.nixlore.dev>
References: <298415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298415#issuecomment-4044443564
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I've recently begun using NixOS, and I'm absolutely in love with it. I recently setup a project that uses DynamoRIO and I spent whole day today learning about flakes and how to add external packages in my nix dev shell. Here is the flake that I came up with for a project that includes dynamorio.
> 
> {
>   inputs = {
>     nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
>   };
>   outputs =
>     { self, nixpkgs }:
>     let
>       system = "x86_64-linux";
>       pkgs = nixpkgs.legacyPackages.${system};
> 
>       # For dynamic instrumentation
>       # At the time of writing this flake, dynamorio is not packaged in NixOS
>       dynamorio = pkgs.stdenv.mkDerivation {
>         name = "dynamorio";
>         version = "11.91";
>         src = pkgs.fetchFromGitHub {
>           owner = "DynamoRIO";
>           repo = "dynamorio";
>           rev = "475a52253907f47ffa321735f756e39b48decaad";
>           hash = "sha256-6zDkU4IeCFaZPPhxpw/XXJE45MuSmvpqGZY0YirlLkA=";
>           fetchSubmodules = true;
>         };
>         nativeBuildInputs = with pkgs; [
>           cmake
>           ninja
>           perl
>           makeWrapper
>         ];
> 
>         buildInputs = with pkgs; [
>           zlib
>           libunwind
>           snappy
>           lz4
>           xxHash
>         ];
>         cmakeFlags = [
>           "-DCMAKE_BUILD_TYPE=Release"
>         ];
> 
>         postInstall = ''
>           # Wrap drrun to pass -root so correct root path is selected
>           # By default drrun expects to be executed fromt the project root where it was actually built
>           # Or either it expects to have been installed through an official release package
>           # In this case it's none of that, but we must not forget my friend! WE ARE ON NIX!!
>           wrapProgram $out/bin64/drrun --add-flags "-root $out"
> 
>           # A simple symbolic link to make all binaries available in PATH
>           # stdenv.mkDerivation expects all binaries to be in in $our/bin, but DynamoRIO installs at $out/bin64
>           ln -sv $out/bin64 $out/bin
>         '';
>       };
>     in
>     {
>       # make available dynamorio as a package in this flake
>       # can also add default package as this tool if we want later on
>       # the code for that will be much similar to that of dynamorio, except that src will be "."
>       packages.${system} = {
>         dynamorio = dynamorio;
>       };
> 
>       # create a dev shell with all required packages
>       devShells.${system} = {
>         default = pkgs.mkShell {
>           packages = with pkgs; [
>             dynamorio
>             meson
>             ninja
>           ];
>         };
>       };
>     };
> }
> 
> I don't know whether the `dynamorio` part of the flake matches the standard followed in nixpkgs. I would absolutely love if I can get the `dynamorio` part only merged as a derivation in nixpkgs so that it can me marked as added. Although the above code is only tested on `x86_64-linux` system, I think this can be a good start :-)

Awesome. Thank you! Maybe I'll give a try to open the PR :)
