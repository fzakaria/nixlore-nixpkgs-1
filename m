From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Wed, 21 May 2025 08:58:52 +0000
Message-ID: <409327.rc2099756330@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2099756330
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

We potentially don't need the fifo here. In the subshells below we could use:

```
exec 3>&0
```

before running xargs to redirect fd 3 to stdin.
