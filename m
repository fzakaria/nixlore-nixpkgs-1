From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 04:58:10 +0000
Message-ID: <409327.rc2101625372@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099750478@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099750478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101625372
X-GitHub-Login: DavHau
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

I tried this now, but the xargs based implementation is still twice as fast compared to this (tested on a couple thousand files).

Here the `wait` based implementation which I benchmarked:
```
auditTmpdirPP() {
    local dir="$1"
    [ -e "$dir" ] || return 0

    echo "checking for references to \$TMPDIR/ in $dir..."

    local -A pid_file type
    local pid tmp_jobs=0

    _handle_one_result() {
        pids="${!type[@]}"
        if wait -n -p pid $pids; then
            code=$?
        else
            code=$?
        fi
        ((--tmp_jobs))
        if (( code != 0 )); then
            echo "${type[$pid]^} file ${pid_file[$pid]} contains a forbidden reference to \$TMPDIR/"
            exit 1
        fi
        unset 'type[$pid]'
        unset 'pid_file[$pid]'
    }

    find "$dir" -type f -not -path '*/.build-id/*' -print0 \
    | while IFS= read -r -d '' f; do
        if isELF "$f"; then
            # echo "checking ELF file $f"
            ( ! { printf :; patchelf --print-rpath "$f"; } | grep -q -F ":$TMPDIR/" ) &
            pid=$!
            type[$pid]="elf"
        elif isScript "$f"; then
            # echo "checking script file $f"
            [[ -e "${f%/*}/.${f##*/}-wrapped" ]] || continue
            ( ! grep -q -F "$TMPDIR/" "$f" ) &
            pid=$!
            type[$pid]="script"
        else
            continue
        fi

        pid_file[$pid]="$f"
        ((++tmp_jobs))

        while (( $tmp_jobs >= "$NIX_BUILD_CORES" )); do
            _handle_one_result
        done
    done

    while (( $tmp_jobs > 0 )); do
        _handle_one_result
    done

}
```
