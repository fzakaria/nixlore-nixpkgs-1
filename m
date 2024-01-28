From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Sun, 28 Jan 2024 16:39:22 +0000
Message-ID: <284508.rc1468899690@nixpkgs.nixlore.dev>
In-Reply-To: <284508.patch.a9161ceb5a36@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev> <284508.patch.a9161ceb5a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#discussion_r1468899690
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -83,8 +83,12 @@ def write_line(self) -> str:
> [...]
> -def eprint(*args, **kwargs) -> None:
> -    print(args, **kwargs, file=sys.stderr)
> +def eprint(*args: Any, **kwargs: Any) -> None:
> +    print(*args, **kwargs, file=sys.stderr)
> +
> +
> +def normalize_path(path: str) -> str:
> +    return str("/" + os.path.normpath(path).lstrip("/"))

Note that normpath has this note [here](https://docs.python.org/3/library/os.path.html#os.path.normpath)

> On POSIX systems, in accordance with [IEEE Std 1003.1 2013 Edition; 4.13 Pathname Resolution](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap04.html#tag_04_13), if a pathname begins with exactly two slashes, the first component following the leading characters may be interpreted in an implementation-defined manner, although more than two leading characters shall be treated as a single character.

And indeed, `os.path.normpath("//foo")` returns `'//foo'`. `lstrip('/')` works regardless to remove the two slashes but I don't know what exactly the implementation defined behavior is here, it might not for a different input. To avoid this, maybe ensure that there will never be exactly two slashes:

```suggestion
    return str("///" + os.path.normpath(path).lstrip("/"))
```

No idea if this is necessary though.
