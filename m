From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-modules
Date: Thu, 19 Sep 2024 15:41:04 +0000
Message-ID: <339507.c2361373887@nixpkgs.nixlore.dev>
In-Reply-To: <339507@nixpkgs.nixlore.dev>
References: <339507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339507#issuecomment-2361373887
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll need to extend the `linuxPackages` attribute set by using `extend()`. So it should look like this:
> 
> ```nix
> nixpkgs.overlays = [
>   (
>     final: prev: {
>       linuxPackages = prev.linuxPackages.extend (
>         _lpfinal: _lpprev: {
>           vmware = prev.linuxPackages.vmware.overrideAttrs (_oldAttrs: {
>             version = "workstation-17.5.2-k6.9+-unstable-2024-08-22";
>             src = final.fetchFromGitHub {
>               owner = "nan0desu";
>               repo = "vmware-host-modules";
>               rev = "b489870663afa6bb60277a42a6390c032c63d0fa";
>               hash = "sha256-9t4a4rnaPA4p/SccmOwsL0GsH2gTWlvFkvkRoZX4DJE=";
>             };
>           });
>         }
>       );
>     }
>   )
> ];
> ```
> 
> Also, if you have set your kernel like in the following code block anywhere, use whatever you used (in the code block below `linuxPackages_latest`) instead of `linuxPackages`.
> 
> ```nix
> kernelPackages = pkgs.linuxPackages_latest;
> ```

Hey, this actually worked. How did you figure out the sha256 hash? That's the thing that I also had issue about.
