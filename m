From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghunt: add missing dependencies
Date: Tue, 16 Apr 2024 09:01:20 +0000
Message-ID: <304315.rc1567006568@nixpkgs.nixlore.dev>
In-Reply-To: <304315.patch.419771a5ef12@nixpkgs.nixlore.dev>
References: <304315@nixpkgs.nixlore.dev> <304315.patch.419771a5ef12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304315#discussion_r1567006568
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghunt/package.nix b/pkgs/by-name/gh/ghunt/package.nix
> @@ -38,6 +38,8 @@ python3.pkgs.buildPythonApplication rec {
>      python-dateutil
>      rich
>      trio
> +    packaging
> +    h2
>    ];

`h2` is an extra dep of [`httpx`](https://github.com/mxrch/GHunt/blob/master/requirements.txt#L2C7-L2C12).

```suggestion
    packaging
  ] ++ httpx.optional-dependencies.http2;
```
