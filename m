From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 11:10:19 +0000
Message-ID: <366067.rc1890056704@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.38a5cfb2fbec@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.38a5cfb2fbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1890056704
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
> @@ -1,52 +1,60 @@
> [...]
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
> +      autoSignDarwinBinariesHook
> +    ];
>  
>    # https://github.com/NixOS/nixpkgs/issues/38991
>    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
>    env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";

```diff
-  env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
+  env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.isLinux "${glibcLocales}/lib/locale/locale-archive";
```
