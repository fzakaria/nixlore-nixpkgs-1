From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: init at 4.0.0
Date: Wed, 05 Feb 2025 14:38:06 +0000
Message-ID: <373544.rc1943062435@nixpkgs.nixlore.dev>
In-Reply-To: <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev> <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544#discussion_r1943062435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "Pillow = \">=9.3,<11.0\"" "Pillow = \"^11\""
> +    substituteInPlace pyproject.toml \

```suggestion
      --replace-fail "Pillow = \">=9.3,<11.0\"" "Pillow = \"^11\"" \
```
Can we use relaxDeps?
