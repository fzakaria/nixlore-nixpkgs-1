From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Sun, 26 May 2024 16:20:58 +0000
Message-ID: <311767.rc1615259223@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1615259223
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -476,8 +484,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>      # References *not* to nuke from (sys)config files
>      keep-references = concatMapStringsSep " " (val: "-e ${val}") ([
> -      (placeholder "out") libxcrypt
> -    ] ++ optionals tzdataSupport [
> +      (placeholder "out") ] ++ ((optionals (libxcrypt != null)) [libxcrypt])
> +    ++ optionals tzdataSupport [
>        tzdata
>      ]);

```suggestion
      (placeholder "out")
    ] ++ lib.optional (libxcrypt != null) libxcrypt
      ++ lib.optional tzdataSupport tzdata
    );
```
