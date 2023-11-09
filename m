From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ionoscloud: init at 6.1.8
Date: Thu, 09 Nov 2023 03:48:46 +0000
Message-ID: <266263.rc1387451878@nixpkgs.nixlore.dev>
In-Reply-To: <266263.patch.0590b13a4de1@nixpkgs.nixlore.dev>
References: <266263@nixpkgs.nixlore.dev> <266263.patch.0590b13a4de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266263#discussion_r1387451878
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionoscloud/default.nix b/pkgs/development/python-modules/ionoscloud/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash= "sha256-QQNDqKZ+X+w5vHFXr793QqRjShNBZ182DyD3fUUxqkc=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ urllib3 six certifi python-dateutil asn1crypto ];
> +
> +  buildInputs = [ pytest pytest-cov pytest-randomly ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook pytest-randomly ];
```
Could you please use `pytestCheckHook` instead?
Also, we do not need to measure coverage because we test to ensure the package works.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
