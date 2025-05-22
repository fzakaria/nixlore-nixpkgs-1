From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 05:20:09 +0000
Message-ID: <409327.rc2101650894@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099749014@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099749014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101650894
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,50 @@ auditTmpdir() {
> [...]
> +                exit 1
>              fi
> -        fi
> +        ' _ < "$script_fifo"
> +    ) &
> +    local pid_script=$!
> +
> +    wait "$pid_elf" "$pid_script"

What's the benefit of this? The only case where the processes would return negative is when they already printed an error. I see no point in re-printing.
