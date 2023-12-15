From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Fri, 15 Dec 2023 16:35:38 +0000
Message-ID: <274011.rc1428184531@nixpkgs.nixlore.dev>
In-Reply-To: <274011.rc1427365212@nixpkgs.nixlore.dev>
References: <274011@nixpkgs.nixlore.dev> <274011.rc1427365212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274011#discussion_r1428184531
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    preConfigure = ''
> +    # Strip ./configure invocation from autogen (which create some required
> +    # files), and allow default mechanism to call ./configure with all required
> +    # arguments
> +    sed -i '$d' autogen.sh

Good idea, I'd fix right now
