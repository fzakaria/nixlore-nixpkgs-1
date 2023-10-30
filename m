From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 21:42:58 +0000
Message-ID: <263048.rc1376833304@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376818701@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376818701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376833304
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

This could be a symptom that we call the expression taking arguments from the wrong/inconsistent package sets?
