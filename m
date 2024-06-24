From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 08:24:23 +0000
Message-ID: <294504.rc1650563486@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1650563486
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -266,36 +291,18 @@ let
>        # resulting LLVM IR isn't platform-independent this doesn't give you much.
>        # In fact, I tried to test the result in a VM-test, but as soon as JIT was used to optimize
>        # a query, postgres would coredump with `Illegal instruction`.
> -      broken = (jitSupport && stdenv.hostPlatform != stdenv.buildPlatform)
> -        # Allmost all tests fail FATAL errors for v12 and v13
> -        || (jitSupport && stdenv.hostPlatform.isMusl && olderThan "14");
> +      broken = jitSupport && stdenv.hostPlatform != stdenv.buildPlatform;

In general, platforms are not comparable, using `canExecute` function seems appropriate here.

```suggestion
      broken = jitSupport && !stdenv.hostPlatform.canExecute stdenv.buildPlatform;
```
