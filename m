From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add actionlint script and fix linting errors
Date: Fri, 22 Nov 2024 13:06:06 +0000
Message-ID: <358087.rc1853888176@nixpkgs.nixlore.dev>
In-Reply-To: <358087.patch.2adf40958121@nixpkgs.nixlore.dev>
References: <358087@nixpkgs.nixlore.dev> <358087.patch.2adf40958121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358087#discussion_r1853888176
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -107,7 +107,7 @@ jobs:
>                    echo "$errors"
>                  else
>                    # just print in plain text
> -                  echo "$errors" | sed 's/^:://'
> +                  echo "${errors//::/}"

```suggestion
                  echo "${errors/::/}"
```

```
$ errors="::info: foo::bar"
$ echo "$errors" | sed 's/^:://'
info: foo::bar
$ echo "${errors//::/}"
info: foobar
$ echo "${errors/::/}"
info: foo::bar
```
