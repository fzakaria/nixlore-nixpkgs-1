From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.1
Date: Tue, 19 Dec 2023 01:20:31 +0000
Message-ID: <275284.rc1430803460@nixpkgs.nixlore.dev>
In-Reply-To: <275284.patch.aeb939f81f65@nixpkgs.nixlore.dev>
References: <275284@nixpkgs.nixlore.dev> <275284.patch.aeb939f81f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275284#discussion_r1430803460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -96,7 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional useOpenSSL openssl
>    ++ lib.optional cursesUI ncurses
>    ++ lib.optional qt5UI qtbase
> -  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration;
> +  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration
> +  ++ lib.optional (stdenv.isDarwin) CoreServices;

```suggestion
  ++ lib.optional (stdenv.isDarwin) CoreServices
  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration;
```

A bit smaller diff
