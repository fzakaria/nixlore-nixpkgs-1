From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 19 Mar 2024 23:50:23 +0000
Message-ID: <293498.rc1531279908@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531279908
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -1,48 +1,31 @@
> [...]
> -, stdenvNoCC
>  , fetchurl
> -, _7zz
> +, darwin
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +darwin.installBinaryPackage rec {

thought it was preferred to use the finalAttrs pattern over rec, why switch?
