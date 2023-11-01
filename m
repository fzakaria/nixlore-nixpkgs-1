From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Wed, 01 Nov 2023 08:47:58 +0000
Message-ID: <264463.rc1378532375@nixpkgs.nixlore.dev>
In-Reply-To: <264463.rc1376857159@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev> <264463.rc1376857159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#discussion_r1378532375
X-GitHub-Login: GaetanLepage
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

In this case, there is no direct need for the `passthru` trick (no circular dependency problem). Hence, I have just set `catchConflicts` to `false` in the main scope. Is that a problem ?
