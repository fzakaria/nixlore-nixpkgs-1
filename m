From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.18.0 -> 5.21.0
Date: Tue, 15 Oct 2024 17:48:06 +0000
Message-ID: <348844.rc1801661087@nixpkgs.nixlore.dev>
In-Reply-To: <348844.patch.f1c5aa778511@nixpkgs.nixlore.dev>
References: <348844@nixpkgs.nixlore.dev> <348844.patch.f1c5aa778511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348844#discussion_r1801661087
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -33,21 +32,23 @@ rustPlatform.buildRustPackage rec {
> [...]
>    buildInputs = [
>      openssl
>      protobuf
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
>  
> -  # FIXME: Workaround Rust 1.80 support by updating time to 0.3.36
> -  # https://github.com/prisma/prisma-engines/issues/4989
> +  # FIXME: fix this upstream and remove this patch with the next version update.

Upstream uses an older compiler version which doesn't produce the warning (turned into an error by `#[deny(warnings)]`), temporarily just silence the warning in this file.
