From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar-free: add setupHook
Date: Fri, 27 Sep 2024 16:14:39 +0000
Message-ID: <344723.rc1778865472@nixpkgs.nixlore.dev>
In-Reply-To: <344723.patch.76f6b5efdf7d@nixpkgs.nixlore.dev>
References: <344723@nixpkgs.nixlore.dev> <344723.patch.76f6b5efdf7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344723#discussion_r1778865472
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-free/setup-hook.sh b/pkgs/by-name/un/unrar-free/setup-hook.sh
> @@ -0,0 +1,5 @@
> +unpackCmdHooks+=(_tryUnrarFree)
> +_tryUnrarFree() {
> +    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
> +    unrar-free x "$curSrc" >/dev/null

Will not work:

```
$ ./result/bin/unrar-free --help
Usage: unrar-free [OPTION...] ARCHIVE [FILE...] [DESTINATION]
Extract files from rar archives.

  -P, --print                Print archive files to stdout
  -x, --extract              Extract files from archive (default)
  -t, --list                 List files in archive
  -f, --force                Overwrite files when extracting
      --extract-newer        Only extract newer files from the archive
      --extract-no-paths     Don't create directories while extracting
  -i, --outfile=FILE         File to print the messages to (nul is short for
                             /dev/null, err is short for /dev/stderr)
  -p, --password             Decrypt archive using a password
  -?, --help                 Give this help list
      --usage                Give a short usage message
  -V, --version              Print program version
```

And yes, sadly, `unrar-free` does not support flags without a `-`.
