From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fawltydeps: init at 0.20.0
Date: Sun, 29 Jun 2025 04:14:19 +0000
Message-ID: <420483.rc2173591485@nixpkgs.nixlore.dev>
In-Reply-To: <420483.rc2172706046@nixpkgs.nixlore.dev>
References: <420483@nixpkgs.nixlore.dev> <420483.rc2172706046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420483#discussion_r2173591485
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fawltydeps/package.nix b/pkgs/by-name/fa/fawltydeps/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "tests/test_install_deps.py"
> +    "tests/test_local_env.py"
> +    "tests/test_packages.py"
> +    "tests/test_resolver.py"
> +    "tests/test_settings.py"
> +    "tests/test_traverse_project.py"
> +    "tests/test_types.py"
> +  ];

Adding `writableTmpDirAsHomeHook` to supress this warning:

```
../../nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /homeless-shelter/.cache/pytest/v/cache/nodeids: [Errno 13] Permission denied: '/homeless-shelter'
    config.cache.set("cache/nodeids", sorted(self.cached_nodeids))

../../nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/stepwise.py:51
  /nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/stepwise.py:51: PytestCacheWarning: could not create cache path /homeless-shelter/.cache/pytest/v/cache/stepwise: [Errno 13] Permission denied: '/homeless-shelter'
    session.config.cache.set(STEPWISE_CACHE_DIR, [])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
```
