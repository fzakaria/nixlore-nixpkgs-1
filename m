From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: improve error message when install fails due to hash
Date: Sun, 13 Apr 2025 15:30:31 +0000
Message-ID: <397491.rc2041148653@nixpkgs.nixlore.dev>
In-Reply-To: <397491.rc2041110018@nixpkgs.nixlore.dev>
References: <397491@nixpkgs.nixlore.dev> <397491.rc2041110018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397491#discussion_r2041148653
X-GitHub-Login: Scrumplex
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

Hmm. I think the way it is now after your last push is fine.
