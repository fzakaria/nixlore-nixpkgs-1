From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:28:19 +0000
Message-ID: <376299.rc1929999711@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929999711
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +      pushd "$bunRoot"
> +    fi
> +
> +    if [ -z "${bunDeps-}" ]; then
> +      echo "Error: 'bunDeps' must be set when using bunConfigHook."
> +      exit 1
> +    fi
> +

```suggestion

    # `bunDeps` should be a tarball
    unpackFile "$bunDeps"
    bunDepsCopy="$(stripHash "$bunDeps" | xargs realpath)"

```
We can extract the new tarball we created here, then continue as usual
