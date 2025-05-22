From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 07:33:59 +0000
Message-ID: <409327.rc2101853755@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101853755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,56 @@ auditTmpdir() {
> [...]
> -                    exit 1
> -                fi
> +    # Handler: check wrapper scripts concurrently
> +    local pid_script
> +    (
> +        xargs -0 -P "$NIX_BUILD_CORES" -n 1 sh -c '
> +            # ignore empty input
> +            [ -z "$1" ] && exit 0

Same here
