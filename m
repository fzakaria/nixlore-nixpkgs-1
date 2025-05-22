From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 07:30:25 +0000
Message-ID: <409327.rc2101847468@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099756330@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099756330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101847468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,50 @@ auditTmpdir() {
> [...]
> +            elif isScript "$file"; then
> +                if [ -e "$(dirname "$file")/.$(basename "$file")-wrapped" ]; then
> +                    printf '%s\0' "$file" >&4
> +                fi
> +            fi
> +        done
> +        exec 3>&- 4>&-
> +    ) 3> "$elf_fifo" 4> "$script_fifo" &

Right. It looks like bash isn't capable of that. In other languages one could open up pipes like that.
