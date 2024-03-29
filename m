From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Fri, 29 Mar 2024 14:20:21 +0000
Message-ID: <299405.rc1544569226@nixpkgs.nixlore.dev>
In-Reply-To: <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1544569226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -11,40 +11,51 @@
> [...]
> +      testing/unit/test_globmatch.py \
> +      --replace-fail /var/log /test/log
> +    substituteInPlace \
> +      testing/unit/test_selection.py \
> +      --replace-fail /usr/bin /dev
> +    # don't use /tmp/ in tests
> +    substituteInPlace \
> +      duplicity/backends/_testbackend.py \

```suggestion
    substituteInPlace testing/unit/test_globmatch.py \
      --replace-fail /var/log /test/log
    substituteInPlace testing/unit/test_selection.py \
      --replace-fail /usr/bin /dev
    # don't use /tmp/ in tests
    substituteInPlace duplicity/backends/_testbackend.py \
```
