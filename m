From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Sun, 22 Dec 2024 23:26:31 +0000
Message-ID: <356502.rc1895093887@nixpkgs.nixlore.dev>
In-Reply-To: <356502.patch.d1cb670ee647@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev> <356502.patch.d1cb670ee647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#discussion_r1895093887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -597,7 +604,10 @@ in rec {
>        (expr "\t${ind}" value)
>      ]) x));
> 
> -  in ''<?xml version="1.0" encoding="UTF-8"?>
> +  in
> +  # TODO: As discussed in #356502, we should do the actual deprecation in a future release cycle.
> +  lib.warnIf (!escape) "Using `lib.generators.toPlist` without `escape = true` is deprecated"

```suggestion
  lib.warnIf (!escape && lib.oldestSupportedReleaseIsAtLeast 2505) "Using `lib.generators.toPlist` without `escape = true` is deprecated"
```

This ensures that for one release, there won't be any warning, allowing third-party code to migrate to `escape = true` during that time without causing warnings for users.
