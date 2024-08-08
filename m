From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rust/cargo-check-hook: set RUST_TEST_THREADS
Date: Thu, 08 Aug 2024 18:05:04 +0000
Message-ID: <312505.rc1710030508@nixpkgs.nixlore.dev>
In-Reply-To: <312505.rc1605902090@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev> <312505.rc1605902090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505#discussion_r1710030508
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -21,8 +21,15 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-9XSRb5RB82L72RzRWPJ45AJahkRnLwAL7lI2QFqbeko=";
>  
> -  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
> -  doCheck = false;
> +  checkFlags = [

Hey, sorry for the delay.

I can't really say why these specific ones are broken, we probably have to ask who disabled them in the first place (as I'm mostly going from "disable all" to "disable some")
