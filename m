From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: rustls -> native-tls
Date: Sun, 06 Oct 2024 21:34:12 +0000
Message-ID: <346497.rc1789261210@nixpkgs.nixlore.dev>
In-Reply-To: <346497.rc1788584848@nixpkgs.nixlore.dev>
References: <346497@nixpkgs.nixlore.dev> <346497.rc1788584848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346497#discussion_r1789261210
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tealdeer/default.nix b/pkgs/tools/misc/tealdeer/default.nix
> @@ -19,9 +21,24 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoHash = "sha256-WCbpwvCXm54/Cv+TscaqseWzTUd8V1DxmS30fUZZTwI=";
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
> +  cargoBuildFlags = [
> +    # use OpenSSL for the TLS backend instead of the default rustls
> +    "--no-default-features"
> +    "--features=native-tls"
> +  ];

Thanks!  Updated.
