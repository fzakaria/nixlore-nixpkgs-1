From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.passlib: fix bcrypt version compatibility issue
Date: Sat, 27 Jul 2024 05:44:14 +0000
Message-ID: <330315.rc1693851008@nixpkgs.nixlore.dev>
In-Reply-To: <330315.patch.ce10eed7c883@nixpkgs.nixlore.dev>
References: <330315@nixpkgs.nixlore.dev> <330315.patch.ce10eed7c883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330315#discussion_r1693851008
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
> @@ -28,6 +28,13 @@ buildPythonPackage rec {
>      totp = [ cryptography ];
>    };
>  
> +  # Fix for https://foss.heptapod.net/python-libs/passlib/-/issues/190
> +  postPatch = ''
> +    substituteInPlace passlib/handlers/bcrypt.py \
> +      --replace "version = _bcrypt.__about__.__version__" \

```suggestion
      --replace-fail "version = _bcrypt.__about__.__version__" \
```
