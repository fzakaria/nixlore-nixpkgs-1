From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.5.12 -> 1.5.16
Date: Tue, 09 Apr 2024 00:51:47 +0000
Message-ID: <302129.r1987902219@nixpkgs.nixlore.dev>
In-Reply-To: <302129@nixpkgs.nixlore.dev>
References: <302129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302129#pullrequestreview-1987902219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like this might have a data race:
```
________________________ ERROR at setup of test_delete ________________________
...
self = <django.db.backends.sqlite3.base.SQLiteCursorWrapper object at 0x7fffe67b2960>
query = 'INSERT INTO "auth_user" ("password", "last_login", "is_superuser", "username", "first_name", "last_name", "email", ">
params = ('', None, False, 'lori35', 'James', 'Martin', ...)

    def execute(self, query, params=None):
        if params is None:
            return super().execute(query)
        # Extract names if params is a mapping, i.e. "pyformat" style is used.
        param_names = list(params) if isinstance(params, Mapping) else None
        query = self.convert_query(query, param_names=param_names)
>       return super().execute(query, params)
E       django.db.utils.IntegrityError: UNIQUE constraint failed: auth_user.username
```
