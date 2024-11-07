From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-cms: init at 4.1.3
Date: Thu, 07 Nov 2024 10:08:23 +0000
Message-ID: <354163.rc1832406395@nixpkgs.nixlore.dev>
In-Reply-To: <354163.patch.43f0d6603f68@nixpkgs.nixlore.dev>
References: <354163@nixpkgs.nixlore.dev> <354163.patch.43f0d6603f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354163#discussion_r1832406395
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    dj-database-url
> +    djangocms-text-ckeditor
> +    iptools
> +    ruff

```suggestion
    dj-database-url
    djangocms-text-ckeditor
    iptools
```
We don't need `pytestCheckHook` since we use custom checkPhase.
`ruff` is a formatter, so we don't want to run it in tests.
