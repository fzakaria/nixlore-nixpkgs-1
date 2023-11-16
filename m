From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Thu, 16 Nov 2023 15:30:37 +0000
Message-ID: <267758.rc1395910432@nixpkgs.nixlore.dev>
In-Reply-To: <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1395910432
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    # See setup.py:24. These are added dynamically for use on Linux. Darwin has
> +    # its own set of requirements.
> +    psutil distro
> +  ];
> +
> +  buildInputs = [
> +    tomlkit typeguard pytest pytest-socket httpretty mock coverage

Use `pytestCheckHook` and related testing components in a `checkInputs` section.
