From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:30:48 +0000
Message-ID: <290715.rc1605899617@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605899617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -0,0 +1,44 @@
> [...]
> +    echo "Executing pnpmConfigHook"
> +
> +    if [ -n "${pnpmRoot-}" ]; then
> +      pushd "$pnpmRoot"
> +    fi
> +
> +    if [ -z "${pnpmDeps-}" ]; then
> +      echo "Error: 'pnpmDeps' should be set when using pnpmConfigHook."

```suggestion
      echo "Error: 'pnpmDeps' must be set when using pnpmConfigHook."
```
