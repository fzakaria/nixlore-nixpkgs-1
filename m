From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 14:11:55 +0000
Message-ID: <418255.rc2236661469@nixpkgs.nixlore.dev>
In-Reply-To: <418255.patch.7d9a26a0b458@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.patch.7d9a26a0b458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236661469
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -30,17 +31,22 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [
>      "--enable-optional-progs"
>      "--enable-libkeymap"
>      "--disable-nls"
>    ]
> +  ++ lib.optionals (!withVlock) [
> +    "--disable-vlock"

```suggestion
    (lib.enableFeature withVlock "vlock")
```
