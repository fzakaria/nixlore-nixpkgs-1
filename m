From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.ydata-profiling: init at 4.7.0
Date: Wed, 17 Apr 2024 14:05:41 +0000
Message-ID: <303350.rc1568907996@nixpkgs.nixlore.dev>
In-Reply-To: <303350.rc1568201262@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev> <303350.rc1568201262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350#discussion_r1568907996
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
> +  };
> +
> +  propagatedBuildInputs = [ attrs multimethod networkx numpy pandas ];
> +
> +  nativeCheckInputs =
> +    [ pytestCheckHook imagehash ]
> +    ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

I'm not sure this is the appropriate use of `final`, seems `lib.fix` is what's used under the hood and also what packages like [`sqlalchemy`](https://github.com/NixOS/nixpkgs/blob/274d22e4c269a3ebc4421529215f3b972db24c84/pkgs/development/python-modules/sqlalchemy/default.nix#L70) use.
