From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.RQuantLib: Fix quantlib
Date: Fri, 29 Mar 2024 22:05:49 +0000
Message-ID: <300087.rc1544908630@nixpkgs.nixlore.dev>
In-Reply-To: <300087.patch.4896b1d57f08@nixpkgs.nixlore.dev>
References: <300087@nixpkgs.nixlore.dev> <300087.patch.4896b1d57f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300087#discussion_r1544908630
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -423,6 +423,7 @@ let
>      Rpoppler = [ pkgs.poppler ];
>      RPostgreSQL = with pkgs; [ postgresql postgresql ];
>      RProtoBuf = [ pkgs.protobuf ];
> +    RQuantLib = with pkgs; [ quantlib.dev boost.dev ];

These aren't native, move them to `buildInputs`.
