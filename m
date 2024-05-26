From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.freud: init at 3.0.0
Date: Sun, 26 May 2024 15:45:01 +0000
Message-ID: <313079.rc1615251661@nixpkgs.nixlore.dev>
In-Reply-To: <313079.rc1615224742@nixpkgs.nixlore.dev>
References: <313079@nixpkgs.nixlore.dev> <313079.rc1615224742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313079#discussion_r1615251661
X-GitHub-Login: doronbehar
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

> We should probably patch that tp just numpy

There is a difference between the two, and many packages require `oldest-supported-numpy`. TBH I don't understand the idea behind this meta package. Note that even in Nixpkgs it is defined to simply propagate numpy so I think it's OK.
