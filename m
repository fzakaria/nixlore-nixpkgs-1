From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wasmer:_5.0.4_=E2=86=92_6.0.0?=
Date: Tue, 03 Jun 2025 19:09:37 +0000
Message-ID: <405782.rc2124695348@nixpkgs.nixlore.dev>
In-Reply-To: <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
References: <405782@nixpkgs.nixlore.dev> <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405782#discussion_r2124695348
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -57,6 +63,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall = ''
> +    # Install the C-API headers, libs, etc.
> +    cp -r package/* $out/
> +
> +    # Ensure the CLI can locate its assets
> +    makeWrapper "$out/bin/wasmer" \
> +      --set WASMER_DIR "$out"
> +  '';

`make build-capi` calls cargo again and builds most of the things we built before again. The final package will also include a lot of duplicate code, as the wasmer executable does not use the wasmer C-API.

Consider a separate package for the c-abi and add that as an optional dependency to wasmer.
