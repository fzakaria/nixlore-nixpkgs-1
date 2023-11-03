From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 03 Nov 2023 16:28:16 +0000
Message-ID: <263048.rc1381951223@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376824194@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376824194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1381951223
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -40,46 +41,47 @@ buildPythonPackage {
> [...]
> -    pytorch-lightning
> -    scikit-learn
> -    scikit-image
> -    cloudpickle
> -    psutil
> -    pytestCheckHook
> -  ];
> +  buildInputs = [ torch ];

What I meant is: might as well revert it and have a smaller diff to receive comments on
