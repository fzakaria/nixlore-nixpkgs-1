From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Wed, 21 May 2025 09:21:03 +0000
Message-ID: <409327.rc2099800984@nixpkgs.nixlore.dev>
In-Reply-To: <409327.rc2099750478@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.rc2099750478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2099800984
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

I think I have even a simpler algorithm (in pseudo code):

```
grepProcs = {}
patchelfProcs = {}

for f in find_files:
  if isElf(f):
     proc = spawn_patchelf(f)
     grepProcs[p] = f
  elif isScript(f):
     proc = spawn_grep(f)
     patchelfProcs[p] = f
  while (len(grepProcs) + len(patchelfProcs) > NIX_BUILD_CORES):
    res, pid = wait_one(grepProcs, patchelfProcs)
    if res != 0:
       if pid in grepProcs:
         error_grep(grepProcs[pid)
       else:
         error_patchelf(patchelfProcs[pid)
    if pid in grepProcs:
       delete grepProcs[pid]
    if pid in patchelfProcs:
       delete grepProcs[pid]
```

The wait_one can be implemented in bash roughly like this:

```
wait -n -p finished_pid "${pids[@]}"
res = $!
```

Instead of pids we would instead interpolate the two associative arrays for `grepProcs` and `grepProcs`.
