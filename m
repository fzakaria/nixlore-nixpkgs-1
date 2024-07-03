From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Wed, 03 Jul 2024 16:23:20 +0000
Message-ID: <324058.rc1664459052@nixpkgs.nixlore.dev>
In-Reply-To: <324058.patch.67022339c923@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.patch.67022339c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1664459052
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -98,13 +98,32 @@ Hydra will never create prebuilt binaries for these platform types, even if they
> [...]
> +In the examples above, `lib.systems.inspect.platformPatterns.isStatic` is an alias for `{ isStatic = true; }` platform pattern. The difference between `isStatic` and `hasSharedLibraries` is that:
> +
> +* isStatic: packages should be statically linked against the dependencies when
> +  possible.
> +
> +* hasSharedLibraries: the platform supports dynamic linking. For example, if set
> +  to `false`, things like dlopen do not work. If the package *requires* dynamic
> +  linking (e.g. loads plugins), it should be considered unavailable on such

```suggestion
  linking (e.g. must load plugins dynamically), it should be considered unavailable on such
```

I don't want to spend too many words on this, but we can hint a bit:

must: plugins may be optional.
dynamically: maybe the plugins can be linked statically; always plugged in. Linux allows this for its modules.
