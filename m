From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.17.2 -> 0.18.0
Date: Sat, 16 Dec 2023 08:29:22 +0000
Message-ID: <274304.rc1428740226@nixpkgs.nixlore.dev>
In-Reply-To: <274304.rc1428740160@nixpkgs.nixlore.dev>
References: <274304@nixpkgs.nixlore.dev> <274304.rc1428740160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274304#discussion_r1428740226
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -3,24 +3,25 @@
> [...]
>      then [ libiconv CoreServices Security ]
>      else [ openssl ];
> -
>    # requires network
>    checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
>  
> -  cargoHash = "sha256-+jz0J1qFK2fZ4OX089pgNtT2vfiOTf39qQjeXmLoFNs=";
> +  cargoHash = if stdenv.isDarwin

also there is still a darwin build failure, but should be easy to fix
