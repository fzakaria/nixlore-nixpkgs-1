From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onefetch: 2.21.0 -> 2.22.0, migrate to by-name
Date: Wed, 13 Nov 2024 02:16:26 +0000
Message-ID: <355063.rc1839272823@nixpkgs.nixlore.dev>
In-Reply-To: <355063.patch.f4a848a25d59@nixpkgs.nixlore.dev>
References: <355063@nixpkgs.nixlore.dev> <355063.patch.f4a848a25d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355063#discussion_r1839272823
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
> @@ -1,39 +1,51 @@
> [...]
> +  stdenv,
> +  darwin,
> +  git,
>  }:
>  
> +let
> +  inherit (darwin) libresolv;
> +  inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;

```suggestion
```
