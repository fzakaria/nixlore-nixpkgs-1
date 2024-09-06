From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Fri, 06 Sep 2024 01:43:16 +0000
Message-ID: <335751.rc1746377055@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742370370@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742370370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1746377055
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -0,0 +1,125 @@
> [...]
> +    fi
> +
> +    if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
> +        cargoBuildNoDefaultFeaturesFlag=--no-default-features
> +    fi
> +
> +    if [ -n "${cargoBuildFeatures-}" ]; then
> +        if [ -n "$__structuredAttrs" ]; then

I'd imagine some do. This is from the original cargoBuildHook though, so we should probably keep this behavior
