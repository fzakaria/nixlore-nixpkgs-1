From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{cymem,spacy-transformers}: modernize
Date: Fri, 26 Apr 2024 15:27:43 +0000
Message-ID: <306990.rc1581196987@nixpkgs.nixlore.dev>
In-Reply-To: <306990.patch.801c59656178@nixpkgs.nixlore.dev>
References: <306990@nixpkgs.nixlore.dev> <306990.patch.801c59656178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306990#discussion_r1581196987
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
> @@ -1,42 +1,54 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-+KCRbjY4P52SWawU1NoMoe+HOV7iujFkwqVe87fWVTE=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
> +    setuptools
> +    cython

The hook remains in `nativeBuildInputs` if I understand the intent behind the new interface
