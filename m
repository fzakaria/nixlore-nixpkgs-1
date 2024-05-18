From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:31:32 +0000
Message-ID: <290715.rc1605899713@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605899713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +    if ! pnpm install --offline --frozen-lockfile --ignore-script; then
> +      echo
> +      echo "ERROR: pnpm failed to install dependencies"
> +      echo
> +
> +      exit 1
> +    fi

Shouldn't we fail anyway if the command fails and the error message doesn't seem to add much.
