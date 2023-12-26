From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-currentuser: init at 0.6.1
Date: Tue, 26 Dec 2023 08:44:30 +0000
Message-ID: <276157.rc1436334956@nixpkgs.nixlore.dev>
In-Reply-To: <276157.rc1436093396@nixpkgs.nixlore.dev>
References: <276157@nixpkgs.nixlore.dev> <276157.rc1436093396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276157#discussion_r1436334956
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ hatchling ];
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  # Running `python manage.py test testapp` as in `make test` fails:
> +  # ModuleNotFoundError: No module named 'testapp'
> +  doCheck = false;

Thanks for the suggestion! I've now tried many combinations of `python -m django`, `manage.py`, in the root directory, in the `tests` directory, running `setup.py`, etc. Nothing seems to work.
I keep getting `ModuleNotFoundError: No module named 'testapp'` originating from [`settings.py`](https://github.com/zsoldosp/django-currentuser/blob/ee77dc6ebbc34d1e853de19248d02c991f1c60a5/settings.py#L54). Could I ask you to give more precise commands to try (or otherwise approve the PR)?
