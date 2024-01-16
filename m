From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 00:14:34 +0000
Message-ID: <279927.rc1452815287@nixpkgs.nixlore.dev>
In-Reply-To: <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1452815287
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix

> libcudaart

You're possibly referring to `cudaPackages.cuda_cudart`. Note this package (as all other cuda packages) conflicts with the unmaintained `cudaPackages.cudatoolkit`

> split cudatoolkit

I believe you'd need a patch updating `dlib` to use `FindCUDAToolkit.cmake` instead of the deprecated `FindCUDAT.cmake`. E.g. conda-forge seems to maintain a patch and AFAIU it's licensed under BSD3: https://github.com/davisking/dlib/issues/2833#issuecomment-1885902146
