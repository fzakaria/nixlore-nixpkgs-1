From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] jujutsu: refactor, add emily to maintainers
Date: Thu, 05 Sep 2024 06:39:41 +0000
Message-ID: <339702.rc1744887784@nixpkgs.nixlore.dev>
In-Reply-To: <339702.patch.e2cf429ed63c@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev> <339702.patch.e2cf429ed63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702#discussion_r1744887784
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      zstd
> +      libgit2
> +      libssh2
> +    ]
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) [ openssl ]

```suggestion
    ++ lib.optional (!stdenv.hostPlatform.isDarwin) openssl
```

```suggestion
    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ]
```
