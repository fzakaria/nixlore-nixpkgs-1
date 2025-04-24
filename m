From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 10:55:16 +0000
Message-ID: <400649.rc2058110122@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058110122
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -164,6 +166,14 @@ makeShellWrapper() {
>                  contents="$(cat "$fileName")"
>                  addValue "$p" "$varName" "$separator" "$contents"
>              done
> +        elif [[ "$p" == "--add-flag" ]]; then
> +            flags="$(printf '%q' "${params[$((n + 1))]}")"

We are [guaranteed](https://github.com/NixOS/nixpkgs/pull/340765) to be using Bash 5 or newer, so let's use

```suggestion
            flags=${params[n + 1]@Q}
```

instead.
