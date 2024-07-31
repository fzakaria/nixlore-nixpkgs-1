From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Wed, 31 Jul 2024 15:07:19 +0000
Message-ID: <323256.rc1698682274@nixpkgs.nixlore.dev>
In-Reply-To: <323256.rc1660007305@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.rc1660007305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1698682274
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -42,56 +44,67 @@ let
> [...]
>    pname = "sile";
> -  version = "0.14.17";
> +  version = "0.15.4";
>  
>    src = fetchurl {
> -    url = "https://github.com/sile-typesetter/sile/releases/download/v${finalAttrs.version}/sile-${finalAttrs.version}.tar.xz";
> -    sha256 = "sha256-f4m+3s7au1FoJQrZ3YDAntKJyOiMPQ11bS0dku4GXgQ=";
> +    url = "https://github.com/sile-typesetter/sile/releases/download/v${finalAttrs.version}/sile-${finalAttrs.version}.tar.zst";

I've always wanted to use ZST; the reason for XV in the first place was that the Ubuntu release on GitHub Actions runners we are using to build the source artifacts had an ancient version of GNU Autotools that did not support ZST compression out of the box. Using XZ was less resistance. With more recent Ubuntu LTS for runners available by default now that is no longer a limitation; and the generated configure scripts work on older systems as well so there were no remaining reasons *not* to use ZST — which has (in my mind) superior properties.

*Then* the whole snafu with XZ being backdoored happened and we had folks complaining about the use of XZ. The complaints don't have much merit since the compromise did not affect generated archives, but since I'd always wanted ZST anyway just switching seemed like the easy move. I switched a bunch of my projects based on that logic.
