From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Wed, 21 May 2025 08:55:21 +0000
Message-ID: <409327.rc2099749014@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2099749014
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

Because we now print other output potentially after the error, we should do something like this:

```suggestion
    wait "$pid_elf" || { echo "Some binaries contain forbidden references to $TMPDIR/. Check the error above!"; exit 1 }}  
    wait "$pid_script" || { echo "Some scripts contain forbidden refences to $TMPDIR/. Check the error above!"; exit 1 }}  
```
