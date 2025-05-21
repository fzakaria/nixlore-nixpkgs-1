From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 20:27:00 +0000
Message-ID: <390150.rc2101105112@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2101044304@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2101044304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2101105112
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -54,25 +55,54 @@ stdenv.mkDerivation rec {
> [...]
> +    writableTmpDirAsHomeHook
>    ];
>  
>    postFixup = ''
>      grep -rlF INTERFACE_INCLUDE_DIRECTORIES "$dev/lib/cmake/Poco" | while read -r f; do
>        substituteInPlace "$f" \
> -        --replace "$"'{_IMPORT_PREFIX}/include' ""
> +        --replace-quiet "$"'{_IMPORT_PREFIX}/include' ""

:/ I'm not loving it.

Something like this would be possible

```
grep -rlF INTERFACE_INCLUDE_DIRECTORIES "$dev/lib/cmake/Poco" | \
while read -r f; do
  if grep -qF '$'"{_IMPORT_PREFIX}/include" "$f"; then
    substituteInPlace "$f" \
      --replace-fail '$'"{_IMPORT_PREFIX}/include" ""
  fi
done
```

But to me, I don't really see what its adding over `--replace-quiet`
