From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] djview: unbreak for darwin & move to pkgs/by-name
Date: Wed, 11 Jun 2025 11:28:33 +0000
Message-ID: <409807.rc2139899189@nixpkgs.nixlore.dev>
In-Reply-To: <409807.patch.9fedd72fb8ca@nixpkgs.nixlore.dev>
References: <409807@nixpkgs.nixlore.dev> <409807.patch.9fedd72fb8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409807#discussion_r2139899189
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/djview/package.nix b/pkgs/by-name/dj/djview/package.nix
> @@ -52,16 +52,27 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  postInstall =
> +    let
> +      Applications = "$out/Applications";
> +    in
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      mkdir -p ${Applications}
> +      cp -a src/djview.app -t ${Applications}

Wait. We'd better link the executable to `$out/bin` so `mainProgram` still works
