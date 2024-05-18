From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rust/cargo-check-hook: set RUST_TEST_THREADS
Date: Sat, 18 May 2024 21:55:00 +0000
Message-ID: <312505.rc1605902090@nixpkgs.nixlore.dev>
In-Reply-To: <312505.patch.c3feefce3ae3@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev> <312505.patch.c3feefce3ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505#discussion_r1605902090
X-GitHub-Login: SuperSandro2000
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

We should add a comment why the tests are disabled
