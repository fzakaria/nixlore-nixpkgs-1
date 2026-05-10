From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 10 May 2026 19:26:19 +0000
Message-ID: <423945.rc3215383704@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r3215383704
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    perl
> +    hexdump
> +  ]
> +  ++ lib.optionals stdenv.buildPlatform.isDarwin [
> +    locale
> +  ];

```suggestion
  nativeCheckInputs = [
    perl
    hexdump
    locale
  ];
```
It's probably safer to make this unconditional: e.g. `locale` is not automatically available either when using `musl` instead of `glibc`.
