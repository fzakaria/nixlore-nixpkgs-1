From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Tue, 30 Jan 2024 07:00:40 +0000
Message-ID: <284508.rc1470676610@nixpkgs.nixlore.dev>
In-Reply-To: <284508.rc1468899690@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev> <284508.rc1468899690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#discussion_r1470676610
X-GitHub-Login: xaverdh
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

ah, now it makes sense. Should not do any harm to use triple slashes here, but I think we should add a reference to that IEEE Standard in the code, since it's otherwise not obvious at all, why we do that
