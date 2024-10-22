From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: 0.11.1 -> 0.18.0
Date: Tue, 22 Oct 2024 06:09:40 +0000
Message-ID: <350323.rc1810007239@nixpkgs.nixlore.dev>
In-Reply-To: <350323.patch.6896e06ebf28@nixpkgs.nixlore.dev>
References: <350323@nixpkgs.nixlore.dev> <350323.patch.6896e06ebf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350323#discussion_r1810007239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -107,55 +131,85 @@ rustPlatform.buildRustPackage {
> [...]
> +    ++ optionals enableCuda cudaBuildInputs
> +    ++ optionals enableRocm rocmBuildInputs;
> +
> +  postInstall = ''
> +      # NOTE: Project contains a subproject for building llama-server
> +      # But, we already have a derivation for this
> +    ln -s ${lib.getExe' llama-cpp "llama-server"} $out/bin/llama-server
> +  '';

My only doubt is about this approach.
Any thought @SuperSandro2000 ?
