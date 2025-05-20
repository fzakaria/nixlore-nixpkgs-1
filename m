From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-auditlog: 3.0.0 -> 3.1.2
Date: Tue, 20 May 2025 05:12:05 +0000
Message-ID: <408945.rc2096936544@nixpkgs.nixlore.dev>
In-Reply-To: <408945.patch.21e09dce2acd@nixpkgs.nixlore.dev>
References: <408945@nixpkgs.nixlore.dev> <408945.patch.21e09dce2acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408945#discussion_r2096936544
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
> @@ -50,22 +50,24 @@ buildPythonPackage rec {
> [...]
> +    cd auditlog_tests
>      # strip escape codes otherwise tests fail
>      # see https://github.com/jazzband/django-auditlog/issues/644
>      TEST_DB_USER=$PGUSER \
>      TEST_DB_HOST=$PGHOST \
> -    ${python.interpreter} runtests.py | cat
> +    ${python.interpreter} ./manage.py test | cat
> +    cd ..

Taken from:
https://github.com/jazzband/django-auditlog/commit/6414b7aedb71828469ae8aa2cf837f1ff430d65f#diff-ef2cef9f88b4fe09ca3082140e67f5ad34fb65fb6e228f119d3812261ae51449
