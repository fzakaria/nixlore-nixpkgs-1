From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speex: add mingw support
Date: Mon, 19 Feb 2024 18:02:44 +0000
Message-ID: <289986.rc1494898127@nixpkgs.nixlore.dev>
In-Reply-To: <289986.patch.d6c3c172e250@nixpkgs.nixlore.dev>
References: <289986@nixpkgs.nixlore.dev> <289986.patch.d6c3c172e250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289986#discussion_r1494898127
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
> @@ -16,19 +24,20 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" "doc" ];
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ fftw speexdsp ];
> +  buildInputs = [ speexdsp ]
> +    ++ lib.optionals withFft [ fftw ];

As is, this is a mass-rebuild and should target the staging branch. But I think if you re-order the buildInputs elements it can eliminate the rebuilds.
