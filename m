From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libesmtp: fix gcc14 build
Date: Wed, 25 Dec 2024 09:25:53 +0000
Message-ID: <368001.rc1897227570@nixpkgs.nixlore.dev>
In-Reply-To: <368001.rc1897013295@nixpkgs.nixlore.dev>
References: <368001@nixpkgs.nixlore.dev> <368001.rc1897013295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368001#discussion_r1897227570
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libesmtp/package.nix b/pkgs/by-name/li/libesmtp/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [ openssl ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";

Thank you, that's cleaner !
