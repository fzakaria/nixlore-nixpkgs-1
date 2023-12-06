From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] groonga: add msgpack-c as default dependency
Date: Wed, 06 Dec 2023 00:38:44 +0000
Message-ID: <272203.rc1416475773@nixpkgs.nixlore.dev>
In-Reply-To: <272203.rc1415705831@nixpkgs.nixlore.dev>
References: <272203@nixpkgs.nixlore.dev> <272203.rc1415705831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272203#discussion_r1416475773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
> @@ -10,7 +10,17 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ postgresql msgpack-c groonga ];
> +  buildInputs =
> +    let
> +      groonga-with-msgpack = groonga.overrideAttrs (oa: {

According to the upstream documentation: https://groonga.org/docs/install/debian.html#build-from-source, msgpack should be added as a dependency by default. So another choice would be to include `msgpack` (or `msgpack-c` if supported) in `buildInputs` unconditionally.
