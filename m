From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: move multiline hook into a function
Date: Mon, 11 Mar 2024 20:20:29 +0000
Message-ID: <295099.rc1520382252@nixpkgs.nixlore.dev>
In-Reply-To: <295099.patch.2ad2295bb3d6@nixpkgs.nixlore.dev>
References: <295099@nixpkgs.nixlore.dev> <295099.patch.2ad2295bb3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295099#discussion_r1520382252
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -88,6 +88,15 @@ autoPatchelf() {
> [...]
> +            echo "${!output}"
> +        done)
> +    fi
> +}
> +
>  # XXX: This should ultimately use fixupOutputHooks but we currently don't have
>  # a way to enforce the order. If we have $runtimeDependencies set, the setup
>  # hook of patchelf is going to ruin everything and strip out those additional

This whole comment belongs on the function, I think.
