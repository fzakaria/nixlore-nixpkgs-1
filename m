From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ebusd service argument passing
Date: Wed, 22 May 2024 03:15:16 +0000
Message-ID: <309517.rc1609201376@nixpkgs.nixlore.dev>
In-Reply-To: <309517.patch.9c9c3848d41d@nixpkgs.nixlore.dev>
References: <309517@nixpkgs.nixlore.dev> <309517.patch.9c9c3848d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309517#discussion_r1609201376
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -90,15 +90,33 @@ rec {
>      mkOption ?
>        k: v: if v == null
>              then []
> -            else [ (mkOptionName k) (lib.generators.mkValueStringDefault {} v) ]
> +            else [ (mkOptionName k) (lib.generators.mkValueStringDefault {} v) ],

The current implementation looks rather backwards. Shouldn't something simple like

```suggestion
            else if optionValueSeparator == null then
              [ (mkOptionName k) (lib.generators.mkValueStringDefault {} v) ]
            else
              [ "${mkOptionName k}${optionValueSeparator}${lib.generators.mkValueStringDefault {} v}" ],
```

work?
