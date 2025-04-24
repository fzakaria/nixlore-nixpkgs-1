From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:43:25 +0000
Message-ID: <401497.rc2059202919@nixpkgs.nixlore.dev>
In-Reply-To: <401497.rc2059188321@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev> <401497.rc2059188321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#discussion_r2059202919
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -72,7 +72,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files"
> +    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \
> +      --skip operation::tests::copy_dir_to_same_location \
> +      --skip operation::tests::copy_file_to_same_location \
> +      --skip operation::tests::copy_file_with_diff_name_to_diff_dir \
> +      --skip operation::tests::copy_file_with_extension_to_same_loc \
> +      --skip operation::tests::copy_to_diff_dir_doesnt_dupe_files \
> +      --skip operation::tests::copying_file_multiple_times_to_same_location"

io-uring is disabled in the nix-sandbox. I can't find official docs stating it, but some other packages note the same thing https://github.com/NixOS/nixpkgs/blob/adff0735600234fbbd09b3e62b197983ec1093e5/pkgs/development/ocaml-modules/uring/default.nix#L41
