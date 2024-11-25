From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Mon, 25 Nov 2024 23:32:51 +0000
Message-ID: <359097.rc1857472325@nixpkgs.nixlore.dev>
In-Reply-To: <359097.patch.5cbc6f562383@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev> <359097.patch.5cbc6f562383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#discussion_r1857472325
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
> @@ -1,18 +1,18 @@
> [...]
> +def dict_to_flags(d: dict[str, Args]) -> list[str]:
>      flags = []
>      for key, value in d.items():
>          flag = f"--{'-'.join(key.split('_'))}"
>          match value:
> -            case None | False:
> +            case None | False | 0 | []:
>                  pass

continue instead of pass
