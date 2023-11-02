From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mouse-actions
Date: Thu, 02 Nov 2023 13:28:29 +0000
Message-ID: <264904.c1790726430@nixpkgs.nixlore.dev>
In-Reply-To: <264904@nixpkgs.nixlore.dev>
References: <264904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264904#issuecomment-1790726430
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I don't know how to contribute to nixpkgs yet so I made a [flake](https://github.com/rgri/nix-mouse-actions) with a working `default.nix`. For anyone who is curious while I read up on submitting a package, here is what I'm doing:
> 
> ```nix
> { lib, fetchFromGitHub, rustPlatform, pkg-config, virtualgl, xorg, libevdev }:
> rustPlatform.buildRustPackage rec {
>   pname = "mouse-actions";
>   version = "v0.4.4";
> 
>   src = fetchFromGitHub {
>     owner = "jersou";
>     repo = pname;
>     rev = version;
>     hash = "sha256-02E4HrKIoBV3qZPVH6Tjz9Bv/mh5C8amO1Ilmd+YO5g=";
>   };
>   cargoHash = "sha256-GRClGC6+3J/YW5jVh7iAb2idD6/PycG854XbBIkfB/c=";
>   buildInputs = [ xorg.libX11 xorg.libXi xorg.libXtst libevdev ];
>   nativeBuildInputs = [ pkg-config virtualgl ];
>   meta = with lib; {
>     # TODO: better description
>     description =
>       "A way to execute some commands from mouse events, a mix between Easystroke and Comiz edge commands";
>     homepage = "https://github.com/BurntSushi/ripgrep";
>     # TODO: license
>     license = licenses.unlicense;
>     # TODO: how to add myself as a maintainer? (rgri)
>     maintainers = [ ];
>   };
> }
> ```
> 
> Criticism is of course welcome.

Use `repo = "mouse-actions"` since `pname` and `repo` are semantically different.

with regards to the meta info, you can use the upstream's meta info

and add yourself to the maintainer list and make a separate commit for that
here are the [docs](https://github.com/NixOS/nixpkgs/blob/02ee79334116c66652a4dff88d5d5a254590cd7f/maintainers/README.md)
then put your name on the `meta.maintainers` of that package. 
you should be able to build the package if you added your name to the maintainer list

then on your pull request, the commits would include you adding yourself to the maintainers and the nix expression for the package

check the [docs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) for more info and feel free to ask more questions
