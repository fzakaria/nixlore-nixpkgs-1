From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: 2.7.2 -> 2.9.0
Date: Thu, 27 Feb 2025 22:05:38 +0000
Message-ID: <382904.rc1974401033@nixpkgs.nixlore.dev>
In-Reply-To: <382904.patch.5a8d0803baa6@nixpkgs.nixlore.dev>
References: <382904@nixpkgs.nixlore.dev> <382904.patch.5a8d0803baa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382904#discussion_r1974401033
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -115,14 +117,26 @@ stdenv.mkDerivation {
>      "test"
>    ];
>  
> +  patches = lib.optionals (version == "2.9.0") [

Doesn't actually work because we're using release tarballs with prebuilt hipified code https://github.com/icl-utk-edu/magma/pull/27#issuecomment-2689205794
