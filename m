From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.knocki: init at 0.3.1
Date: Sat, 13 Jul 2024 21:19:16 +0000
Message-ID: <326900.rc1676949569@nixpkgs.nixlore.dev>
In-Reply-To: <326900.patch.719efe45a8c4@nixpkgs.nixlore.dev>
References: <326900@nixpkgs.nixlore.dev> <326900.patch.719efe45a8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326900#discussion_r1676949569
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knocki/default.nix b/pkgs/development/python-modules/knocki/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "--cov" ""
> +  '';

wouldn't it be better to provide `pytest-cov` as a `nativeCheckInputs`?
