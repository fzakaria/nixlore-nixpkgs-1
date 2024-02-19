From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: Install shell completions.
Date: Mon, 19 Feb 2024 14:22:33 +0000
Message-ID: <289330.rc1494622233@nixpkgs.nixlore.dev>
In-Reply-To: <289330.patch.9f94cdd5f6ad@nixpkgs.nixlore.dev>
References: <289330@nixpkgs.nixlore.dev> <289330.patch.9f94cdd5f6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289330#discussion_r1494622233
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -26,10 +31,17 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
> -  buildInputs = [ curl ] ++ (if stdenv.isDarwin
> +  buildInputs = [ curl installShellFiles ] ++ (if stdenv.isDarwin

Could you please move `installShellFiles` to `nativeBuildInputs`? 
It is not a run-time dependency but a build-time dependency.
