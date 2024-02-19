From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: fix wrong payload in build-composefs-dump
Date: Mon, 19 Feb 2024 21:25:01 +0000
Message-ID: <286956.rc1495024171@nixpkgs.nixlore.dev>
In-Reply-To: <286956.patch.97d61661762f@nixpkgs.nixlore.dev>
References: <286956@nixpkgs.nixlore.dev> <286956.patch.97d61661762f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286956#discussion_r1495024171
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -199,7 +199,8 @@ def main() -> None:
>                          size=os.stat(source).st_size,
>                          filetype=FileType.file,
>                          mode=mode,
> -                        payload=target,
> +                        # payload needs to be relative path in this case
> +                        payload=target.lstrip('/'),

```suggestion
                        payload=target.lstrip("/"),
```
