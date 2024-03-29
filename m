From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.bidict` on darwin
Date: Fri, 29 Mar 2024 18:55:15 +0000
Message-ID: <299933.c2027607227@nixpkgs.nixlore.dev>
In-Reply-To: <299933@nixpkgs.nixlore.dev>
References: <299933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299933#issuecomment-2027607227
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I logged the test phase on the latest commit and the one before that, here’s what’s changed:

- https://github.com/NixOS/nixpkgs/commit/76ea2eb90fc9f732662055fc0e07b3e155ad2e84
```sh
platform darwin -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /dev
configfile: null
plugins: hypothesis-6.91.0, xdist-3.5.0
```

- https://github.com/NixOS/nixpkgs/commit/10bca7eddf27daf4206899bedf36b410389de0a4

```sh
platform darwin -- Python 3.11.8, pytest-8.0.2, pluggy-1.4.0
rootdir: /dev
configfile: null
plugins: hypothesis-6.98.17, xdist-3.5.0
```

Looks like it is to do with the [breaking changes introduced in pytest 8.0](https://docs.pytest.org/en/stable/changelog.html#pytest-8-0-0rc1-2023-12-30)
