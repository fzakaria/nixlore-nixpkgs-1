From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spylls: init at 0.1.5
Date: Tue, 26 Mar 2024 05:42:41 +0000
Message-ID: <295371.rc1538623006@nixpkgs.nixlore.dev>
In-Reply-To: <295371.patch.8ef04d05a005@nixpkgs.nixlore.dev>
References: <295371@nixpkgs.nixlore.dev> <295371.patch.8ef04d05a005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295371#discussion_r1538623006
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spylls/default.nix b/pkgs/development/python-modules/spylls/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-cEWJLcvTJNNoX2nFp2AGPnj7g5kTckzhgHfPCgyT8iA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace poetry.masonry.api poetry.core.masonry.api \
> +    --replace "poetry>=" "poetry-core>="

Could you suggest the use of poetry-core to the upstream?
https://github.com/python-poetry/poetry-core?tab=readme-ov-file#why-is-this-required
