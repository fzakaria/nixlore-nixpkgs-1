From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 00:03:15 +0000
Message-ID: <279927.c1892891775@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1892891775
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cudatoolkit` should not be used anymore, as we now have split derivations that are more granular. The given CUDA capabilities are also not being taken into account here, and CUDA is still broken for Python as well.
> 
> I have fixed these things in #273665, but I haven't had the time to act on the feedback.

So, I've been looking into this a bit more and trying to split `cudatoolkit` into a minimum set of required libs but have been running into some slight issues, I might just be being dumb though. One of the dependencies we need in dlib is `libcudaart` which is used by for example `dlib::cuda::get_num_devices()` (which is helpful debugging if this pr works). However, I cannot seem to find this packaged [individually](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=alpha_asc&type=packages&query=cudaPackages.lib) anywhere or provided by anything other than [cudatoolkit](https://github.com/NixOS/nixpkgs/blob/9b19f5e77dd906cb52dade0b7bd280339d2a1f3d/pkgs/development/cuda-modules/cudatoolkit/default.nix#L331). Would appreciate being pointed in the right direction if you do know anything @hacker1024! Also thought I might ping you in as well @SomeoneSerge if that is alright because you reviewed @hacker1024's similar [pr](https://github.com/NixOS/nixpkgs/pull/273665). Cheers!
