From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 05 Jul 2025 17:18:35 +0000
Message-ID: <421159.rc2187492495@nixpkgs.nixlore.dev>
In-Reply-To: <421159.rc2187015953@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.rc2187015953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2187492495
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'include(clang_tidy)' '''
> +
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'include(clang_format)' '''
> +
> +    substituteInPlace lib/CMakeLists.txt --replace-fail \
> +      'add_subdirectory(tests)' '''

Caution, the third substitution is a different file. Should be
```suggestion
    substituteInPlace CMakeLists.txt \
      --replace-fail 'include(clang_tidy)' ''' \
      --replace-fail 'include(clang_format)' '''

    substituteInPlace lib/CMakeLists.txt \
      --replace-fail 'add_subdirectory(tests)' '''
```
