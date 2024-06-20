From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 4.0.1 -> 4.1.0
Date: Thu, 20 Jun 2024 13:00:11 +0000
Message-ID: <319650.c2180621992@nixpkgs.nixlore.dev>
In-Reply-To: <319650@nixpkgs.nixlore.dev>
References: <319650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319650#issuecomment-2180621992
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whats going on here, `psycopg` import seems to be broken the nixpkgs-review environment
```
python
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import psycopg
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/__init__.py", line 9, in <module>
    from . import pq  # noqa: F401 import early to stabilize side effects
    ^^^^^^^^^^^^^^^^
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/pq/__init__.py", line 114, in <module>
    import_from_libpq()
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/pq/__init__.py", line 94, in import_from_libpq
    __impl__ = module.__impl__
               ^^^^^^^^^^^^^^^
AttributeError: module 'psycopg_c.pq' has no attribute '__impl__'
>>> 
```
