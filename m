From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Thu, 22 May 2025 07:37:15 +0000
Message-ID: <409327.rc2101861227@nixpkgs.nixlore.dev>
In-Reply-To: <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev> <409327.patch.95c782bcde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#discussion_r2101861227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
> @@ -15,25 +15,56 @@ auditTmpdir() {
>  
>      echo "checking for references to $TMPDIR/ in $dir..."
>  
> -    local i
> -    find "$dir" -type f -print0 | while IFS= read -r -d $'\0' i; do
> -        if [[ "$i" =~ .build-id ]]; then continue; fi
> +    local tmpdir="$(mktemp -d)"

I believe she'll check usually complaints when local var declarations are in one line with command substitution. This is what it usually suggests:

```
local foo
foo=$(bar)
```
