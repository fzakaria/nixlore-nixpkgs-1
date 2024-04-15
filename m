From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Aegisub: refactor
Date: Mon, 15 Apr 2024 22:18:57 +0000
Message-ID: <304345.rc1566496069@nixpkgs.nixlore.dev>
In-Reply-To: <304345.patch.e691d542b55b@nixpkgs.nixlore.dev>
References: <304345@nixpkgs.nixlore.dev> <304345.patch.e691d542b55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304345#discussion_r1566496069
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    libiconv
> +    libuchardet
> +    pcre
> +    wxGTK
> +    zlib
> +  ]
> +  ++ lib.optionals alsaSupport [ alsa-lib ]
> +  ++ lib.optionals openalSupport [ openal ]

```suggestion
  ++ lib.optionals (openalSupport && !stdenv.isDarwin) [ openal ]
```
