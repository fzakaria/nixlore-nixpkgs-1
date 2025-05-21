From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Wed, 21 May 2025 08:56:01 +0000
Message-ID: <409327.rc2099750478@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2099750478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,50 @@ auditTmpdir() {
> [...]
> +    mkfifo "$elf_fifo" "$script_fifo"
>  
> -        if isELF "$i"; then
> -            if { printf :; patchelf --print-rpath "$i"; } | grep -q -F ":$TMPDIR/"; then
> -                echo "RPATH of binary $i contains a forbidden reference to $TMPDIR/"
> +    # Classifier: identify ELF and script files
> +    (
> +        find "$dir" -type f -not -path '*/.build-id/*' -print0 \

Since this is significantly more complex the old code. Have you checked the time of the vs the old code for a reasonable large build directory?
