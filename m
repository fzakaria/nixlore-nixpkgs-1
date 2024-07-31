From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Wed, 31 Jul 2024 14:22:44 +0000
Message-ID: <331174.rc1698608056@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1698378910@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1698378910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1698608056
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "lox";
> +    rev = "v${version}";
> +    hash = "sha256-Iv3ZdfsvFLU6lhlH1n+eQ+KIrXESsnC1S2lVFnKFV08=";
> +  };
> +
> +  propagatedBuildInputs = [ pathos ];
> +
> +  buildInputs = [ pip ];

When I was doing the initial development, it was explicitly calling `pip` during the build. It looks like that might have been something that was improperly passing through the pytest runs. Removing this now still results in the library building fine.
