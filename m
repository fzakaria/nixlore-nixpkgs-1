From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Wed, 03 Jul 2024 16:24:47 +0000
Message-ID: <324058.rc1664460713@nixpkgs.nixlore.dev>
In-Reply-To: <324058.patch.67022339c923@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.patch.67022339c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1664460713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -98,13 +98,32 @@ Hydra will never create prebuilt binaries for these platform types, even if they
> [...]
>    meta.badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
>  }
>  ```
>  
> +In the examples above, `lib.systems.inspect.platformPatterns.isStatic` is an alias for `{ isStatic = true; }` platform pattern. The difference between `isStatic` and `hasSharedLibraries` is that:
> +
> +* isStatic: packages should be statically linked against the dependencies when
> +  possible.

```suggestion
  possible. Dynamic linking may or may not be available.
```
