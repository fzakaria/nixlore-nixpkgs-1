From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:48:45 +0000
Message-ID: <390952.rc2061542117@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061542117
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -236,6 +259,9 @@ let
>              moduleType = type;
>            };
>            _module.specialArgs = specialArgs;
> +          # This is not actually assigned
> +          # 'apply' discards the value but keeps the definition

This line doesn't seem to be part of the problem, so I don't think we need to explain it here.
If the workaround is fixed properly this line can probably stick around.
Also I expect user expectations about this option to be met by the workaround anyway.
```suggestion
```
