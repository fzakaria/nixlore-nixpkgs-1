From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mfa3: init at 0.13.0
Date: Sun, 27 Oct 2024 16:59:03 +0000
Message-ID: <350697.rc1818141518@nixpkgs.nixlore.dev>
In-Reply-To: <350697.patch.0995809cca85@nixpkgs.nixlore.dev>
References: <350697@nixpkgs.nixlore.dev> <350697.patch.0995809cca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350697#discussion_r1818141518
X-GitHub-Login: SuperSandro2000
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

Do we must run coverage? Since we don't really do anything with it, it would be nicer to omit them.
