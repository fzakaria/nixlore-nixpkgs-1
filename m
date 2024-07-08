From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: Add dependency on 'invoke' python package
Date: Mon, 08 Jul 2024 18:17:31 +0000
Message-ID: <325556.rc1669081628@nixpkgs.nixlore.dev>
In-Reply-To: <325556.patch.c035424c74f7@nixpkgs.nixlore.dev>
References: <325556@nixpkgs.nixlore.dev> <325556.patch.c035424c74f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325556#discussion_r1669081628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -76,6 +76,7 @@ let self = python3.pkgs.buildPythonApplication rec {
>      cryptography
>      ecdsa
>      idna
> +    invoke

I am guessing this is from paramiko ssh backend so something like the following might be clearer:

```nix
] ++ paramiko.optional-dependencies.invoke ++ [
```

I believe it is required because duplicity [parses `ssh_config`](https://gitlab.com/duplicity/duplicity/-/blob/rel.2.2.3/duplicity/backends/ssh_paramiko_backend.py#L465), which requires the [extra dependencies](https://www.paramiko.org/installing.html#paramiko-itself) for the `invoke` feature when [`Match exec`](https://docs.paramiko.org/en/latest/api/config.html#keywords-currently-supported) is used.

Other optional features might be needed as well but not sure:

https://github.com/NixOS/nixpkgs/blob/67ab30a1aac28c793dc119a74ceab95643a330f8/pkgs/development/python-modules/paramiko/default.nix#L49-L59
