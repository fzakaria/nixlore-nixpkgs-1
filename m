From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 00:17:41 +0000
Message-ID: <288072.rc1534885045@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1534340918@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1534340918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1534885045
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,36 +49,42 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = let
> +    romsRepo = fetchFromGitHub {
> +      owner = "86Box";
> +      repo = "roms";
> +      rev = "v${version}";
> +      hash = "sha256-1HtoizO0QIGNjQTW0clzRp40h1ulw55+iTYz12UJSms=";
> +    };
> +  in (lib.optionalString stdenv.isLinux ''

nice
