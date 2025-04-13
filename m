From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: improve error message when install fails due to hash
Date: Sun, 13 Apr 2025 15:17:12 +0000
Message-ID: <397491.rc2041145720@nixpkgs.nixlore.dev>
In-Reply-To: <397491.rc2041110018@nixpkgs.nixlore.dev>
References: <397491@nixpkgs.nixlore.dev> <397491.rc2041110018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397491#discussion_r2041145720
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -44,11 +44,24 @@ pnpmConfigHook() {
> [...]
>  
> -    pnpm install \
> +    if
> +        ! pnpm install \
>          --offline \
>          --ignore-scripts \
>          "${pnpmInstallFlags[@]}" \
>          --frozen-lockfile

I'm not sure whats the preferred indentation in bash inside a condition, I was also thinking of
```bash
    if
        ! pnpm install \
            --offline \
            --ignore-scripts \
            "${pnpmInstallFlags[@]}" \
            --frozen-lockfile
    then
```

or
```bash
    if pnpm install \
        --offline \
        --ignore-scripts \
        "${pnpmInstallFlags[@]}" \
        --frozen-lockfile; then
```

But one looks weirder than the other for me. Please comment the code in the specific style you'd like
