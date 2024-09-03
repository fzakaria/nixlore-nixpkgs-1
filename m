From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Tue, 03 Sep 2024 18:06:09 +0000
Message-ID: <339303.rc1742470730@nixpkgs.nixlore.dev>
In-Reply-To: <339303.rc1742456992@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.rc1742456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1742470730
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1329,7 +1329,9 @@ with pkgs;
>  
>    replaceDependency = callPackage ../build-support/replace-dependency.nix { };
>  
> -  replaceVars = callPackage ../build-support/replace-vars { };
> +  replaceVars = callPackage ../build-support/replace-vars { } // {
> +    withoutCheck = callPackage ../build-support/replace-vars { doCheck = false; };
> +  };

> Is this some `__functor` magic?

Yes, kind of. An attrset with `__functor` is _also_ just an attrset.

```
nix-repl> replaceVars = callPackage ./pkgs/build-support/replace-vars { }

nix-repl> replaceVars
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /home/philip/Code/github.com/philiptaron/nixpkgs/lib/trivial.nix:957:19»;
  override = { ... };
}

nix-repl> replaceVars // { a = 42; }
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /home/philip/Code/github.com/philiptaron/nixpkgs/lib/trivial.nix:957:19»;
  a = 42;
  override = { ... };
}
```

It's used a couple places in `all-packages.nix`:

1. https://github.com/NixOS/nixpkgs/blob/6cc3e274c947096556c57d2b05dad5acda395b74/pkgs/top-level/all-packages.nix#L4036-L4038
2. https://github.com/NixOS/nixpkgs/blob/6cc3e274c947096556c57d2b05dad5acda395b74/pkgs/top-level/all-packages.nix#L15825 (where I learned this trick)
3. https://github.com/NixOS/nixpkgs/blob/6cc3e274c947096556c57d2b05dad5acda395b74/pkgs/top-level/all-packages.nix#L33290-L33295
4. https://github.com/NixOS/nixpkgs/blob/6cc3e274c947096556c57d2b05dad5acda395b74/pkgs/top-level/all-packages.nix#L33961-L33964
