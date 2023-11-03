From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 03 Nov 2023 16:35:17 +0000
Message-ID: <263048.rc1381959117@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376818701@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376818701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1381959117
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
> @@ -44,13 +44,38 @@ buildPythonPackage {
>      pandas
>    ];
>  
> +  # This is ONLY turned off when we have testing enabled.
> +  # The reason we do this is because of duplicate packages in the enclosure
> +  # when using the packages in nativeCheckInputs.
> +  # Affected packages: grpcio protobuf tensorboard tensorboard-plugin-profile

Maybe we can make tensorflow use https://discourse.nixos.org/t/allowing-multiple-versions-of-python-package-in-pythonpath-nixpkgs/3849 `python-rewrite-imports` for its old protobuf - later
