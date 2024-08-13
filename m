From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jianpu-ly: init at 1.801
Date: Tue, 13 Aug 2024 09:04:38 +0000
Message-ID: <328894.rc1714938319@nixpkgs.nixlore.dev>
In-Reply-To: <328894@nixpkgs.nixlore.dev>
References: <328894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328894#discussion_r1714938319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -37,9 +39,13 @@ buildPythonPackage rec {
> [...]
>      rich
> -  ];
> +    pynvml
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ nvidia-ml-py ];
> +
> +  pythonRemoveDeps = [
> +    "nvidia-ml-py3"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "nvidia-ml-py" ];

```suggestion
  ] ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ "nvidia-ml-py" ];

```
