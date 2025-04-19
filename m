From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Sat, 19 Apr 2025 08:19:45 +0000
Message-ID: <398406.rc2051429121@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2048403608@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2048403608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2051429121
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  buildAndTestSubdir = "crates/codebook-lsp";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-mrC3fj6BJIpQRHVbMet7J0Vu9qowXJvm6D47YNK5eMg=";
> +
> +  nativeBuildInputs = [
> +    perl

^ At the moment $out does not depend on openssl. I don't think we want to build a vendored copy of openssl here.
