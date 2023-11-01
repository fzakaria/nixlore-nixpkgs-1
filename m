From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 01:11:04 +0000
Message-ID: <264675.rc1378300645@nixpkgs.nixlore.dev>
In-Reply-To: <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378300645
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaribcaption/package.nix b/pkgs/by-name/li/libaribcaption/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    lib.optionals (!stdenv.isDarwin) [ fontconfig freetype ]
> +    ++ lib.optionals stdenv.isDarwin [ CoreFoundation CoreGraphics CoreText ];
> +
> +  meta = with lib; {
> +    description = "Portable ARIB STD-B24 Caption Decoder/Renderer";
> +    homepage = "https://github.com/xqq/libaribcaption";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chayleaf ];

added `platforms` and `changelog`

```suggestion
    description = "Portable ARIB STD-B24 Caption Decoder/Renderer";
    homepage = "https://github.com/xqq/libaribcaption";
    changelog = "https://github.com/xqq/libaribcaption/releases/tag/${src.rev}";
    license = licenses.mit;
    maintainers = with maintainers; [ chayleaf ];
    platforms = platforms.unix ++ platforms.windows;
```
