From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 07:32:38 +0000
Message-ID: <409327.rc2101851206@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101851206
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,56 @@ auditTmpdir() {
> [...]
> +            fi
> +        done
> +        exec 3>&- 4>&-
> +    ) 3> "$elf_fifo" 4> "$script_fifo" &
> +
> +    # Handler: check RPATHs concurrently
> +    (
> +        xargs -0 -P "$NIX_BUILD_CORES" -n 1 sh -c '

--no-run-if-empty you probably want this for all xargs
