From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true
Date: Tue, 11 Mar 2025 17:33:22 +0000
Message-ID: <388908.rc1989819705@nixpkgs.nixlore.dev>
In-Reply-To: <388908.patch.adad17e2d039@nixpkgs.nixlore.dev>
References: <388908@nixpkgs.nixlore.dev> <388908.patch.adad17e2d039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388908#discussion_r1989819705
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -19,5 +19,5 @@ mkdir $out
>  # in stdenv.
>  mkdir $out/nix-support
>  if [ "$propagatedUserEnvPkgs" ]; then
> -    printf '%s ' $propagatedUserEnvPkgs > $out/nix-support/propagated-user-env-packages
> +    printf '%s ' "${propagatedUserEnvPkgs[@]}" > $out/nix-support/propagated-user-env-packages

I personally prefer

```suggestion
    echo -n "${propagatedUserEnvPkgs[*]} " > $out/nix-support/propagated-user-env-packages
```

but it's not a blocker.
