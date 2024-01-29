From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Mon, 29 Jan 2024 01:24:13 +0000
Message-ID: <284508.rc1468989845@nixpkgs.nixlore.dev>
In-Reply-To: <284508.rc1468899690@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev> <284508.rc1468899690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#discussion_r1468989845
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

Oh, I'm an idiot. Of course I mean this:

```suggestion
    return str("/" + os.path.normpath('///' + path).lstrip("/"))
```

> Not sure I understand why you want triple / here? I think the code should work as it is..

Because of the implementation defined behavior for paths beginning with //, as I said.
