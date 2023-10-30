From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 21:25:32 +0000
Message-ID: <263048.rc1376819661@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376818701@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376818701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376819661
X-GitHub-Login: Madouura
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

I'm not sure, but it complained about duplicate packages in the enclosure without ``catchConflicts`` so I put the message there.
