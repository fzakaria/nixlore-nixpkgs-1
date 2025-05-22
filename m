From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 07:28:45 +0000
Message-ID: <409327.rc2101844363@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099749014@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099749014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101844363
X-GitHub-Login: Mic92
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

The idea was if it prints multiple things that might look like an error it might not be clear which one caused the build to fail. Usually a user expects the last error to be the root cause but here we delay the termination so this might be no longer the case. This way we make sure to not send people down the wrong rabbit hole.
