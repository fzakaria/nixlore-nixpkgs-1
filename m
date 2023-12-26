From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-modeltranslation: init at 0.18.11
Date: Tue, 26 Dec 2023 21:20:34 +0000
Message-ID: <276342.rc1436617956@nixpkgs.nixlore.dev>
In-Reply-To: <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
References: <276342@nixpkgs.nixlore.dev> <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276342#discussion_r1436617956
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-modeltranslation/default.nix b/pkgs/development/python-modules/django-modeltranslation/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov pytest-django parameterized ];
> +
> +  # I would try to remove `pytest-cov` completely but it is simpler this way
> +  pytestFlagsArray = [ "--no-cov" ];

please use substitueinplace to remove these cov flags:
https://github.com/deschler/django-modeltranslation/blob/master/pytest.ini#L6-L8
