From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mecab-nodic,mecab,python3Package.uamqp,source-highlight: fix build with clang 16
Date: Sat, 04 Nov 2023 17:25:53 +0000
Message-ID: <265344.rc1382433056@nixpkgs.nixlore.dev>
In-Reply-To: <265344.patch.3f99aef10e40@nixpkgs.nixlore.dev>
References: <265344@nixpkgs.nixlore.dev> <265344.patch.3f99aef10e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265344#discussion_r1382433056
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/source-highlight/default.nix b/pkgs/tools/text/source-highlight/default.nix
> @@ -14,16 +14,23 @@ stdenv.mkDerivation rec {
> [...]
>        name = "gcc-12.patch";
> -      url = "http://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=ab9fe5cb9b85c5afab94f2a7f4b6d7d473c14ee9";
> -      sha256 = "1v33zd2766k7cdgmajw2lffw9wd7v4f8z01f40z53f6bp608nr62";
> +      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=ab9fe5cb9b85c5afab94f2a7f4b6d7d473c14ee9";
> +      hash = "sha256-wmSLgLnLuFE+IC6AjxzZp/HEnaOCS1VfY2cac0T7Y+w=";
> +    })
> +    # Adds compatibility with C++17 by removing the `register` storage class specifier.
> +    (fetchpatch {

Can we make this patch optional on staging-next to reduce Linux rebuilds?
