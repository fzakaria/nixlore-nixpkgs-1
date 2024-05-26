From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.freud: init at 3.0.0
Date: Sun, 26 May 2024 16:08:39 +0000
Message-ID: <313079.rc1615256016@nixpkgs.nixlore.dev>
In-Reply-To: <313079.rc1615225163@nixpkgs.nixlore.dev>
References: <313079@nixpkgs.nixlore.dev> <313079.rc1615225163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313079#discussion_r1615256016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +  # Because we prefer to not `leaveDotGit`, we need to fool upstream into
> +  # thinking we left the .git files in the submodules, so cmake won't think we
> +  # didn't initialize them.
> +  preConfigure = builtins.map (submodule: ''
> +    touch extern/${submodule}/.git
> +  '') [ "fsph" "Eigen" "voro++" ];

> Why not use our Eigen?

Indeed it would have been nice, I haven't thought about it. However, upstream doesn't seem to support that out of the box via a cmake option or a like. Also I'm not sure it will save us space, because upstream doesn't distribute eventually all of eigen's libraries. I added a sentence to the comment explaining the reasoning.
