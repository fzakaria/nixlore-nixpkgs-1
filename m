From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Fri, 24 May 2024 21:46:06 +0000
Message-ID: <314175.rc1614058691@nixpkgs.nixlore.dev>
In-Reply-To: <314175.patch.4d6d293fad1a@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev> <314175.patch.4d6d293fad1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#discussion_r1614058691
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -74,13 +74,17 @@ stripDirs() {
> [...]
>  
> +        # Do not strip lib/debug. This is a directory used by setup-hooks/separate-debug-info.sh.
> +        # Print out each file's device and inode (which will be the same if two files are hardlinked
> +        # or are the same file found through different symlinks), followed by its path...
> +        find $paths -type f "${excludeFlags[@]}" -a '!' -path "$prefix/lib/debug/*" -printf '%D-%i,%p\0' |
> +            # ... sort/uniq by device/inode, then cut them out and keep the path, ...
> +            sort -t, -k1,1 -u -z | cut -d, -f2- -z |
> +            # and finally strip each unique path in parallel.

```suggestion
            # and finally strip each unique path in parallel.
```
