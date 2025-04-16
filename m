From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Wed, 16 Apr 2025 12:24:03 +0000
Message-ID: <398600.rc2046812404@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2046812404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -3,32 +3,27 @@
> [...]
> -  wrapQtAppsHook,
>    zlib,
>  
> -  LocalAuthentication,
> +  darwin,
>  
>    withKeePassBrowser ? true,
>    withKeePassBrowserPasskeys ? true,

I meant, that we move the condition `stdenv.hostPlatform.isLinux` to here to replace the true's.
