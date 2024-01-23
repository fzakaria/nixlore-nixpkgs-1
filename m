From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 23 Jan 2024 00:12:51 +0000
Message-ID: <279927.rc1462576859@nixpkgs.nixlore.dev>
In-Reply-To: <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1462576859
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face-recognition/default.nix b/pkgs/development/python-modules/face-recognition/default.nix
> @@ -36,6 +36,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # Disable tests
> +  doCheck = false;

Last nit! Can you make this `doCheck = !cudaSupport` please
