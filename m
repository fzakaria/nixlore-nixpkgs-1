From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:02:01 +0000
Message-ID: <341980.rc1759979790@nixpkgs.nixlore.dev>
In-Reply-To: <341980.patch.c2ec21099379@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.patch.c2ec21099379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759979790
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -112,14 +109,24 @@ stdenv.mkDerivation rec {
>        "-DCMAKE_CXX_FLAGS=-fpermissive"
>      ];
>  
> -  outputs = [ "out" "source" ];
> +  outputs = [

This was on purpose. RFC 166 allows for short lists on a single line, but `nixfmt` is not smart enough to figure this out. https://github.com/NixOS/nixfmt/issues/206
