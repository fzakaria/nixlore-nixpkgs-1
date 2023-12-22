From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soci: fix darwin build
Date: Fri, 22 Dec 2023 08:13:31 +0000
Message-ID: <275884.rc1434824615@nixpkgs.nixlore.dev>
In-Reply-To: <275884.rc1434662987@nixpkgs.nixlore.dev>
References: <275884@nixpkgs.nixlore.dev> <275884.rc1434662987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275884#discussion_r1434824615
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
> @@ -29,7 +30,13 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +  ] ++ lib.optionals stdenv.isDarwin (
> +    (with darwin.apple_sdk_11_0.frameworks; [
> +      Kerberos
> +    ])
> +  );

thanks! sorry didn't realize I got logged out from GitHub and could not accept. Hence made [17ba915](https://github.com/NixOS/nixpkgs/pull/275884/commits/17ba91535836c1fa7877dd7997ca163329e907b9).
