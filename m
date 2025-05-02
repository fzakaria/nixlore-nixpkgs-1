From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Fri, 02 May 2025 19:14:48 +0000
Message-ID: <401753.rc2072044960@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072044960
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    swig
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3 ];
> +
> +  checkInputs = [ gtest ];

This `gtest` dependency is not used.
See https://github.com/gazebosim/gz-math/blob/297ba737672ab6d36732b2d54b7b31d662d8bffc/test/CMakeLists.txt#L8.
https://github.com/NixOS/nixpkgs/pull/401787 also accounted for this.
