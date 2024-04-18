From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.kserve: init at 0.12.1
Date: Thu, 18 Apr 2024 13:40:10 +0000
Message-ID: <304646.rc1570779841@nixpkgs.nixlore.dev>
In-Reply-To: <304646.patch.30de55fe83a5@nixpkgs.nixlore.dev>
References: <304646@nixpkgs.nixlore.dev> <304646.patch.30de55fe83a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304646#discussion_r1570779841
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timing-asgi/default.nix b/pkgs/development/python-modules/timing-asgi/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    inherit version;
> +    hash = "sha256-XwQLJYhHbASN0J2Mj8S3EVK5RlR09cGJmh93wrQA5G8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace poetry.masonry.api poetry.core.masonry.api \
> +    --replace "poetry>=" "poetry-core>="

`--replace-warn` or `--replace-fail` for futureproof-ness
