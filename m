From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.freud: init at 3.0.0
Date: Sun, 26 May 2024 15:26:56 +0000
Message-ID: <313079.rc1615224742@nixpkgs.nixlore.dev>
In-Reply-To: <313079.patch.d5f26ad1c930@nixpkgs.nixlore.dev>
References: <313079@nixpkgs.nixlore.dev> <313079.patch.d5f26ad1c930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313079#discussion_r1615224742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  preConfigure = builtins.map (submodule: ''
> +    touch extern/${submodule}/.git
> +  '') [ "fsph" "Eigen" "voro++" ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    cython
> +    oldest-supported-numpy

We should probably patch that tp just numpy
