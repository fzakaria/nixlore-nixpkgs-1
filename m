From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Fri, 21 Aug 2026 04:19:05 +0000
Message-ID: <371092.rc3827228747@nixpkgs.nixlore.dev>
In-Reply-To: <371092.r4989640275@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.r4989640275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r3827228747
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
> @@ -53,7 +53,8 @@ in
>    ++ optionals langRust [ cargo ]
>    # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
>    # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
> -  ++ optionals buildPlatform.isDarwin [ gnused ];
> +  ++ optionals buildPlatform.isDarwin [ gnused ]
> +  ++ optionals withoutTargetLibc [ autoconf269 ];

`autoconf269` is already present in the unconditional `nativeBuildInputs` at line 47, so this appends the same derivation a second time. Delete if it's a leftover.

```suggestion
  ++ optionals buildPlatform.isDarwin [ gnused ];
```
