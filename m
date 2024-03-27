From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spylls: init at 0.1.5
Date: Wed, 27 Mar 2024 14:46:41 +0000
Message-ID: <295371.rc1541268778@nixpkgs.nixlore.dev>
In-Reply-To: <295371.rc1538623006@nixpkgs.nixlore.dev>
References: <295371@nixpkgs.nixlore.dev> <295371.rc1538623006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295371#discussion_r1541268778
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

Thank you.
Then please fetch the patch. (or replace `--replace` with newer `--replace-fail`)
https://nixos.org/manual/nixpkgs/unstable/#fun-substitute-replace-fail
