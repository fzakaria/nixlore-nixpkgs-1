From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Tue, 21 Jan 2025 19:57:30 +0000
Message-ID: <375584.rc1924293365@nixpkgs.nixlore.dev>
In-Reply-To: <375584.patch.e41ded712f0a@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev> <375584.patch.e41ded712f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#discussion_r1924293365
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libui/default.nix b/pkgs/development/libraries/libui/default.nix
> @@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
>      lib.optional stdenv.hostPlatform.isLinux gtk3
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
>  
> +  env = lib.optionalAttrs stdenv.cc.isGNU {
> +    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";

```suggestion
    CFLAGS = "-D_DEFAULT_SOURCE";
```
