From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Mon, 30 Oct 2023 22:15:43 +0000
Message-ID: <264463.rc1376857159@nixpkgs.nixlore.dev>
In-Reply-To: <264463.patch.00138c96aa59@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev> <264463.patch.00138c96aa59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#discussion_r1376857159
X-GitHub-Login: SomeoneSerge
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

Have you seen the approach in https://github.com/NixOS/nixpkgs/blob/3fdb70efbba3047c2ed2cceacf3d63ae4e5bdf5f/pkgs/development/python-modules/cleanlab/default.nix#L47-L52 (https://github.com/NixOS/nixpkgs/pull/263048)? Specifically, the disabling of `catchConflicts` for the `doCheck` passthru test.

Also is it specifically protobuf that causes conflicts?
