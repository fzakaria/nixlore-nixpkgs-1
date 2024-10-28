From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mfa3: init at 0.13.0
Date: Mon, 28 Oct 2024 09:07:50 +0000
Message-ID: <350697.rc1818628272@nixpkgs.nixlore.dev>
In-Reply-To: <350697.rc1818141518@nixpkgs.nixlore.dev>
References: <350697@nixpkgs.nixlore.dev> <350697.rc1818141518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350697#discussion_r1818628272
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mfa3/default.nix b/pkgs/development/python-modules/django-mfa3/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # qrcode 8.0 not supported yet
> +  # See https://github.com/xi/django-mfa3/pull/14
> +  pythonRelaxDeps = [ "qrcode" ];
> +
> +  nativeCheckInputs = [ coverage ];
> +
> +  checkPhase = ''
> +    coverage run -m django test --settings tests.settings

Good point, fixed it!
