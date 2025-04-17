From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libsForQt5.qtwebengine.out
Date: Thu, 17 Apr 2025 17:18:04 +0000
Message-ID: <393832.c2813596665@nixpkgs.nixlore.dev>
In-Reply-To: <393832@nixpkgs.nixlore.dev>
References: <393832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393832#issuecomment-2813596665
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah it's quite a beast to build - I think it takes well over an hour for me as well, but 12 hours seems excessive depending on hardware.
> 
> Looking at the dependency tree, this component is only used in 1 place in the graphical installer iso:
> 

Your machine must be really fast. Mine is still building in the background till now 😅

> ```
> $ nix why-depends /nix/store/1irikmdvn4zq6s0wfzvqj88gsw3j82sn-nixos-graphical-25.05pre784457.9115088d5334-x86_64-linux.iso /nix/store/xy2k8kf4a4nxm1lg1n21xad72n7zx2k8-qtwebengine-5.15.18
> /nix/store/1irikmdvn4zq6s0wfzvqj88gsw3j82sn-nixos-graphical-25.05pre784457.9115088d5334-x86_64-linux.iso
> └───/nix/store/7x1418rb4srb9djk831g79w5xcv3knv8-nixos-system-nixos-25.05pre784457.9115088d5334
>     └───/nix/store/70y87maffxqqhrglfpmg1lccc040czg3-calamares-3.3.13
>         └───/nix/store/0k29x55s6if5r6afj3x69mhgyiigj7wz-qtwebengine-5.15.18-bin
>             └───/nix/store/xy2k8kf4a4nxm1lg1n21xad72n7zx2k8-qtwebengine-5.15.18
> ```
> 
> An alternative approach might be to see if we could update the calamares package to build against qt6, then instead of analyzing this particular unreproducibility we could help it become irrelevant ;). I'll see if the qt6 version has the same problem now :)

Ah that makes sense! Let me know what you find out
