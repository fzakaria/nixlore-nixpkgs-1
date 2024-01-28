From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Sun, 28 Jan 2024 23:32:52 +0000
Message-ID: <284508.rc1468962132@nixpkgs.nixlore.dev>
In-Reply-To: <284508.rc1468899690@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev> <284508.rc1468899690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#discussion_r1468962132
X-GitHub-Login: nikstur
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

> maybe ensure that there will never be exactly two slashes

I'm doing something even better: I ensure that the path I have just normalized doesn't haven *any* leading slash and then only add the one leading slash I need.
