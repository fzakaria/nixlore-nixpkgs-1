From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 05 Jul 2025 09:31:40 +0000
Message-ID: <421159.rc2187015953@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2187015953
X-GitHub-Login: Aleksanaa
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

```suggestion
    substituteInPlace CMakeLists.txt \
      --replace-fail 'include(clang_tidy)' ''' \
      --replace-fail 'include(clang_format)' ''' \
      --replace-fail 'add_subdirectory(tests)' '''
```
