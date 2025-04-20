From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechat-unwrapped: 4.5.1 -> 4.6.2
Date: Sun, 20 Apr 2025 00:53:57 +0000
Message-ID: <400201.rc2051609351@nixpkgs.nixlore.dev>
In-Reply-To: <400201.patch.26d396ad8d5c@nixpkgs.nixlore.dev>
References: <400201@nixpkgs.nixlore.dev> <400201.patch.26d396ad8d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400201#discussion_r2051609351
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -120,19 +121,22 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.cmakeBool "ENABLE_TESTS" enableTests)
>      ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib" ]
> -    ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins;
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      (lib.cmakeFeature "ICONV_LIBRARY" "${libiconv}/lib/libiconv.dylib")
> +    ]
> +    ++ map (p: (lib.cmakeBool p.cmakeFlag p.enabled)) plugins;

```suggestion
    ++ map (p: lib.cmakeBool p.cmakeFlag p.enabled) plugins;
```
