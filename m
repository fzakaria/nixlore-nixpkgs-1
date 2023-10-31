From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 31 Oct 2023 04:41:46 +0000
Message-ID: <263048.rc1377046846@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376824194@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376824194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1377046846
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

`buildInputs` haven't changed, only the formatting has -> extra diff
