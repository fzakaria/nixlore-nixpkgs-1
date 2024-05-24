From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Fri, 24 May 2024 21:18:11 +0000
Message-ID: <313144.rc1614032977@nixpkgs.nixlore.dev>
In-Reply-To: <313144.patch.7c1185b3a423@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.patch.7c1185b3a423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1614032977
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -85,7 +94,7 @@ rec {
>      list:
>      if list == [] || length list == 1
>      then list
> -    else tail (lib.concatMap (x: [separator x]) list);
> +    else builtins.tail (lib.concatMap (x: [separator x]) list);

Instead of doing this, you can add
```nix
  inherit (lib) head tail;
```

to the top `let in`

(the preference should be to get symbols from `lib`, because it's more flexible)
