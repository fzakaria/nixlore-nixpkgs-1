From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 03:10:52 +0000
Message-ID: <373924.rc1915887134@nixpkgs.nixlore.dev>
In-Reply-To: <373924.patch.6ad8f0640cdf@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.patch.6ad8f0640cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1915887134
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

@GaetanLepage  just wondering, why was this removed in the first place? Want to make sure I'm not overlooking anything by adding it back
