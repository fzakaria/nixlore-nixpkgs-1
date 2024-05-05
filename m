From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Sun, 05 May 2024 10:50:56 +0000
Message-ID: <306490.rc1590277283@nixpkgs.nixlore.dev>
In-Reply-To: <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1590277283
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -12,14 +12,14 @@
>  , withGpio ? stdenv.isLinux
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Can you please change this to 

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

`rec` is discouraged, and I don't want to include it more.
Otherwise LGTM.
