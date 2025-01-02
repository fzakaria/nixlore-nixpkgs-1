From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:19:52 +0000
Message-ID: <370254.rc1900981853@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900960300@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900960300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900981853
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  hmmer,
> +}:
> +
> +let
> +  python = python3.override {
> +    self = python;
> +    packageOverrides = final: prev: {
> +      typeguard = prev.typeguard.overridePythonAttrs (oldAttrs: rec {

I remove the pin and then override it because this package is too old to work.
