From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 13:34:27 +0000
Message-ID: <263048.rc1389400013@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1389365761@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1389365761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1389400013
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
> @@ -44,13 +44,38 @@ buildPythonPackage {
> [...]
>    ];
>  
> +  # This is ONLY turned off when we have testing enabled.
> +  # The reason we do this is because of duplicate packages in the enclosure
> +  # when using the packages in nativeCheckInputs.
> +  # Affected packages: grpcio protobuf tensorboard tensorboard-plugin-profile
> +  catchConflicts = (!doCheck);
> +  doCheck = true;

Yes, but since ``catchConflicts`` requires it to be defined, we must define it manually.
Otherwise, the derivation won't build with this error: ``error: undefined variable 'doCheck'``
