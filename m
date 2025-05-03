From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 03 May 2025 14:36:03 +0000
Message-ID: <401753.rc2072407028@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072044960@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072044960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072407028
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

This change was not correct. You're meant to remove the vendored folder and use gtest from nixpkgs; This is the exact opposite. The Pull Request I linked shows you how to do this.
