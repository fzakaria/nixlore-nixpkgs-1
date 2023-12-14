From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Thu, 14 Dec 2023 22:26:43 +0000
Message-ID: <274011.rc1427365212@nixpkgs.nixlore.dev>
In-Reply-To: <274011.patch.170a2beda748@nixpkgs.nixlore.dev>
References: <274011@nixpkgs.nixlore.dev> <274011.patch.170a2beda748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274011#discussion_r1427365212
X-GitHub-Login: Mindavi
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

It seems more appropriate to put this in postPatch. But the patch LGTM otherwise, and locally it seems to work well.
