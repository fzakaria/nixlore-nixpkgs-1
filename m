From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 15:00:36 +0000
Message-ID: <353142.rc1826584028@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#discussion_r1826584028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -6,9 +6,15 @@ declare -A hardeningEnableMap=()
> [...]
> +  for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@-}; do
> +    hardeningEnableMap["$flag"]=1
> +  done
> +else
> +  for flag in "${NIX_HARDENING_ENABLE_@suffixSalt@[@]}"; do
> +    hardeningEnableMap["$flag"]=1
> +  done
> +fi

So the idea of #318614 was to avoid putting those `if structuredAttrs` everywhere. How about something like this?

```suggestion
for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@[*]}; do
  hardeningEnableMap["$flag"]=1
done
```

This should work for both strings and arrays.
