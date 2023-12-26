From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-currentuser: init at 0.6.1
Date: Tue, 26 Dec 2023 09:10:22 +0000
Message-ID: <276157.rc1436348611@nixpkgs.nixlore.dev>
In-Reply-To: <276157.rc1436093396@nixpkgs.nixlore.dev>
References: <276157@nixpkgs.nixlore.dev> <276157.rc1436093396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276157#discussion_r1436348611
X-GitHub-Login: DerDennisOP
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

```
checkPhase = ''
    runHook preCheck
    ${python.interpreter} -m django check --settings=test_settings # or django check setup.py or something similar
    runHook postCheck
  '';
```
