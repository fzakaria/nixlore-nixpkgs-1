From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support gnutls
Date: Mon, 19 Feb 2024 20:11:13 +0000
Message-ID: <290003.rc1494980722@nixpkgs.nixlore.dev>
In-Reply-To: <290003.patch.936e2ce2e8c7@nixpkgs.nixlore.dev>
References: <290003@nixpkgs.nixlore.dev> <290003.patch.936e2ce2e8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290003#discussion_r1494980722
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -64,7 +64,9 @@ stdenv.mkDerivation rec {
>      hash = "sha256-90/FlUsn1Oxt+7Ed6ph4iLWxJCiaNwOvytoO5SD0Fz4=";
>    };
>  
> -  outputs = [ "bin" "dev" "out" "man" "devdoc" ];
> +  outputs = [ "bin" "dev" "out" ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ "devdoc" "man" ];

Keeping the same order of "devdoc" and "man" should avoid mass-rebuild.
