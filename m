From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: refactor
Date: Fri, 23 Aug 2024 13:41:27 +0000
Message-ID: <336745.rc1729000345@nixpkgs.nixlore.dev>
In-Reply-To: <336745.patch.ca007776dd61@nixpkgs.nixlore.dev>
References: <336745@nixpkgs.nixlore.dev> <336745.patch.ca007776dd61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336745#discussion_r1729000345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -36,49 +37,60 @@ stdenv.mkDerivation rec {
> [...]
> +    patchShebangs tests/keepgoing/keepgoing_same_step.sh
> +    patchShebangs tests/keepgoing/keepgoing_smtc.sh
> +    patchShebangs tests/keepgoing/keepgoing_multi_step.sh
> +    patchShebangs tests/junit/junit_assert.sh
> +    patchShebangs tests/junit/junit_timeout_error.sh
> +    patchShebangs tests/junit/junit_expect.sh
> +    patchShebangs tests/junit/junit_cover.sh
> +    patchShebangs tests/junit/junit_nocodeloc.sh

```suggestion
    patchShebangs docs/source/conf.py \
      docs/source/conf.diff \
      tests/autotune/*.sh \
      tests/keepgoing/*.sh \
      tests/junit/*.sh
```
