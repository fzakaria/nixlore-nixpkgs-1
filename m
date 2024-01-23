From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 23 Jan 2024 01:49:44 +0000
Message-ID: <279927.rc1462634204@nixpkgs.nixlore.dev>
In-Reply-To: <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1462634204
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face-recognition/default.nix b/pkgs/development/python-modules/face-recognition/default.nix
> @@ -36,6 +38,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # Disables tests when running with cuda due to https://github.com/NixOS/nixpkgs/issues/225912
> +  doCheck = !config.cudaSupport;

Note for future: I think it's more flexible to expose a passthru in `dlib` and test that intead of the global `config`, because one might override `dlib = prev.dlib.override { cudaSupport = true; }` specifically. But this is good enough as it is IMO
