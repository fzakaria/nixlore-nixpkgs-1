From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Mon, 28 Jul 2025 12:12:57 +0000
Message-ID: <420888.rc2236142986@nixpkgs.nixlore.dev>
In-Reply-To: <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2236142986
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      zlib
> +      bsd2
> +      gpl2Plus
> +      bsd3
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ normalcea ];
> +    platforms = [ "aarch64-linux" ];

Given that it doesn't actually run on Linux anyway, it would probably make more sense to do

```suggestion
    platforms = lib.platforms.aarch64;
```

That way, people can (try to) build it from whatever aarch64 OS they happen to have.  (If it's not buildable _from_ a particular OS, that can be expressed by setting `meta.broken` for that build platform.)
