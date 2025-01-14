From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.levenshtein: 0.26.0 -> 0.27.0
Date: Tue, 14 Jan 2025 09:27:38 +0000
Message-ID: <373668.rc1914504581@nixpkgs.nixlore.dev>
In-Reply-To: <373668.patch.c0954a8d2f38@nixpkgs.nixlore.dev>
References: <373668@nixpkgs.nixlore.dev> <373668.patch.c0954a8d2f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373668#discussion_r1914504581
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
> @@ -44,11 +42,15 @@ buildPythonPackage rec {
> [...]
> -    maintainers = with maintainers; [ fab ];
> +    changelog = "https://github.com/maxbachmann/Levenshtein/blob/v${version}/HISTORY.md";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ fab ];
> +    # Issue with clang >= 19
> +    # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
> +    # https://github.com/rapidfuzz/Levenshtein/issues/71
> +    broken = stdenv.cc.isClang;

```suggestion
    broken = stdenv.cc.libcxx != null # ??
```
technically this is an issue with `libcxx` as clang with libstdc++ should be fine but I think using `stdenv.cc.libcxx` might just be a hack. what you have probably is good enough.
