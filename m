From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 05:14:14 +0000
Message-ID: <409327.rc2101644968@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099762636@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099762636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101644968
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,50 @@ auditTmpdir() {
> [...]
> +            fi
> +        done
> +        exec 3>&- 4>&-
> +    ) 3> "$elf_fifo" 4> "$script_fifo" &
> +
> +    # Handler: check RPATHs concurrently
> +    (
> +        xargs -0 -P "$NIX_BUILD_CORES" -n 1 sh -c '

Yep even if the output contains zero files, there is an overhead of launching two xargs processes.
But overall in most cases the new implementation will be cheaper, because I removed overhead like calling out to `basename` and `dirname` for example.
