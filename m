From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 07:16:40 +0000
Message-ID: <370103.rc1900595081@nixpkgs.nixlore.dev>
In-Reply-To: <370103.patch.34ba1df71353@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.patch.34ba1df71353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900595081
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -7,6 +7,7 @@
>    platformdirs,
>    poetry-core,
>    pytest-aiohttp,
> +  pytest-asyncio,

This appears to be unused. Also, I don't think it's necessary to include this to the check deps as `asyncio` already seems available to `pytest`: 

```
plugins: aiohttp-1.0.5, asyncio-0.23.8, xdist-3.6.1, syrupy-4.8.0, time-machine-2.15.0
asyncio: mode=Mode.AUTO
```
