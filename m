From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.freud: init at 3.0.0
Date: Sun, 02 Jun 2024 15:21:16 +0000
Message-ID: <313079.rc1623484774@nixpkgs.nixlore.dev>
In-Reply-To: <313079.rc1615224742@nixpkgs.nixlore.dev>
References: <313079@nixpkgs.nixlore.dev> <313079.rc1615224742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313079#discussion_r1623484774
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

It is just a meta package which requires the last numpy upstream support IIRC
