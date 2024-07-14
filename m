From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 13:30:55 +0000
Message-ID: <327102.rc1677136308@nixpkgs.nixlore.dev>
In-Reply-To: <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
References: <327102@nixpkgs.nixlore.dev> <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327102#discussion_r1677136308
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -27,39 +31,36 @@
> [...]
>    metalSupport ? stdenv.isDarwin && stdenv.isAarch64,
> -
> -  # You can find list of x86_64 options here: https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
> -  # For ARM here: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html
> -  # If you set "march" to "native", specify "mtune" as well; otherwise, it will be set to "generic". (credit to: https://lemire.me/blog/2018/07/25/it-is-more-complicated-than-i-thought-mtune-march-in-gcc/)
> -  # For example, if you have an AMD Ryzen CPU, you will set "march" to "x86-64" and "mtune" to "znver2"
> -  march ? "",
> -  mtune ? "",

```suggestion
  march ? "",
  mtune ? "",
```

Can't restrict interfaces in the backport
