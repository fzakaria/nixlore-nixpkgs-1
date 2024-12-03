From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcomix: init at 3.11.0
Date: Tue, 03 Dec 2024 07:31:13 +0000
Message-ID: <361354.rc1867180830@nixpkgs.nixlore.dev>
In-Reply-To: <361354.patch.bd9e4e5c6478@nixpkgs.nixlore.dev>
References: <361354@nixpkgs.nixlore.dev> <361354.patch.bd9e4e5c6478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361354#discussion_r1867180830
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcomix/package.nix b/pkgs/by-name/we/webcomix/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = version;
> +    hash = "sha256-Y16+/9TnECMkppgI/BeAbTLWt0M4V/xn1+hM4ILp/+g=";
> +  };
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=1.2.0" poetry-core \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
> +      --replace-fail 'pytest-rerunfailures = "^11.1.2"' 'pytest-rerunfailures = "14.0"'

```suggestion
      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
```
