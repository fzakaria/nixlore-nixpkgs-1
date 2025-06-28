From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluffychat: 1.27.0 -> 2.0.0
Date: Sat, 28 Jun 2025 15:23:04 +0000
Message-ID: <419632.rc2173343996@nixpkgs.nixlore.dev>
In-Reply-To: <419632.patch.61eda88c6584@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev> <419632.patch.61eda88c6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632#discussion_r2173343996
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
> @@ -30,6 +31,10 @@ rustPlatform.buildRustPackage rec {
>      # Disabled because these tests need a different version of anyhow than the package itself
>      "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
>      "--skip=tests::test_execute_generate_on_frb_example_pure_dart"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Timeout on darwin, not related to networking in sandbox

Hydra failure: https://hydra.nixos.org/eval/1816491?filter=flutter_rust_bridge&compare=1816480&full=
