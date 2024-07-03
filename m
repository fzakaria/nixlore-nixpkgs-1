From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Wed, 03 Jul 2024 16:23:36 +0000
Message-ID: <324058.rc1664459354@nixpkgs.nixlore.dev>
In-Reply-To: <324058.patch.67022339c923@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.patch.67022339c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1664459354
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -164,6 +164,10 @@ rec {
>    # apply only to the `parsed` field.
>  
>    platformPatterns = mapAttrs (_: p: { parsed = {}; } // p) {
> +    # Matches platforms that are statically linked. That does not mean that

```suggestion
    # Matches platforms that are statically linked. That does not imply that
```
