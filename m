From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 08:06:18 +0000
Message-ID: <278522.rc1460289952@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460289952
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-info.nix b/lib/flake-info.nix
> @@ -0,0 +1,34 @@
> [...]
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
> +    revisionWithDefault = default: self.rev or default;
> +
> +    # this overrides lib/trivial.nix, in which isFlake is unconditionally set
> +    # to false.
> +    isFlake = true;

We have a bunch of dynamic type checking functions, such as `isString`, `isPath`, etc. This looks like that, and that's a problem, because flakes can be checked reliably with `x._type or null == "flake"`, and it is important enough to warrant a function.

- (and I think time is coming to revisit https://github.com/NixOS/nixpkgs/pull/210572#issuecomment-1384168057)

```suggestion
    # this overrides lib/trivial.nix, in which isFlake is unconditionally set
    # to false.
    isFlakeLib = true;
```
