From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Tue, 31 Oct 2023 00:46:05 +0000
Message-ID: <264463.rc1376935316@nixpkgs.nixlore.dev>
In-Reply-To: <264463.rc1376857159@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev> <264463.rc1376857159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#discussion_r1376935316
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -40,6 +40,10 @@ buildPythonPackage rec {
>      "objax"
>    ];
>  
> +  # Tests require tensorflow which causes conflicts in the closure due to duplicates of the
> +  # following packages: grpcio, protobuf, tensorboard and tensorboard-plugin-profile.
> +  doCheck = false;

You can also just make passthru.tests.check and ``dontInstall``.
Since the purpose is for testing, and it's  a passthru attribute, you can work around the conflict without affecting the actual used package.
