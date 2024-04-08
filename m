From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: document prefixKey more precisely
Date: Mon, 08 Apr 2024 12:04:35 +0000
Message-ID: <302535.rc1555705945@nixpkgs.nixlore.dev>
In-Reply-To: <302535.patch.7b2fede7ae54@nixpkgs.nixlore.dev>
References: <302535@nixpkgs.nixlore.dev> <302535.patch.7b2fede7ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302535#discussion_r1555705945
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -797,15 +797,15 @@ A shell array containing additional arguments passed to the configure script. Yo
>  
>  ##### `dontAddPrefix` {#var-stdenv-dontAddPrefix}
>  
> -By default, the flag `--prefix=$prefix` is added to the configure flags. If this is undesirable, set this variable to true.
> +By default, the flag set by a combination of [`prefixKey`](#var-stdenv-prefixKey) and [`prefix`](#var-stdenv-prefix) is added to the configure flags. If this is undesirable, set this variable to true.

```suggestion
By default, `./configure` is passed the concatenation of [`prefixKey`](#var-stdenv-prefixKey) and [`prefix`](#var-stdenv-prefix) on the command line. Disable this by setting `dontAddPrefix` to `true`.
```

Otherwise it's not clear what that "combination" is.
