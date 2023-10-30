From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 22:57:20 +0000
Message-ID: <263048.rc1376882008@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376829485@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376829485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376882008
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -40,46 +41,47 @@ buildPythonPackage {
> [...]
>  
> -  pythonImportsCheck = [
> -    "torchmetrics"
> -  ];
> +      # A trillion import path mismatch errors
> +      # Surprisingly, this isn't because of catchConflicts being off...
> +      "src/torchmetrics"
> +    ];

Ah right, I remembered the actual reason.
IIRC it was because the inputs in nativeCheckInputs still led to the dependency hell between torchmetrics and pytorch-lightning, even when doCheck is false
